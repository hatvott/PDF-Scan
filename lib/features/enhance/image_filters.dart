import 'dart:io';
import 'dart:math' as math;
import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';
import 'package:image/image.dart' as img;
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

enum ImageFilter { original, clean, magic, bw, grayscale, sharp, bright }

// ---------------------------------------------------------------------------
// Isolate helpers — must be top-level for compute()
// ---------------------------------------------------------------------------

class _FilterArgs {
  final String inputPath;
  final String outputPath;
  final String filterName;
  const _FilterArgs({
    required this.inputPath,
    required this.outputPath,
    required this.filterName,
  });
}

String _applyFilterInIsolate(_FilterArgs args) {
  final bytes = File(args.inputPath).readAsBytesSync();
  final src = img.decodeImage(bytes);
  if (src == null) return args.inputPath;

  if (args.filterName == 'original') return args.inputPath;
  final processed = runFilter(src, args.filterName);

  File(args.outputPath).writeAsBytesSync(img.encodeJpg(processed, quality: 92));
  return args.outputPath;
}

// Preview arguments: same filters as export, but on a downscaled copy so the
// isolate returns in a few tens of ms. The histogram of a downscaled image is
// nearly identical to the full-res one, so the Otsu threshold (B&W) and the
// percentile stretch (Clean) resolve to the same values — the preview is a
// faithful WYSIWYG match for the exported page, just at lower resolution.
class _PreviewArgs {
  final String inputPath;
  final String filterName;
  final int maxDim;
  const _PreviewArgs({
    required this.inputPath,
    required this.filterName,
    required this.maxDim,
  });
}

Uint8List _previewInIsolate(_PreviewArgs args) {
  final bytes = File(args.inputPath).readAsBytesSync();
  var src = img.decodeImage(bytes);
  if (src == null) return bytes; // undecodable — return the original bytes

  // Downscale (preserving aspect) so filtering is fast; skip if already small.
  if (src.width > args.maxDim || src.height > args.maxDim) {
    src = src.width >= src.height
        ? img.copyResize(src, width: args.maxDim)
        : img.copyResize(src, height: args.maxDim);
  }

  final processed =
      args.filterName == 'original' ? src : runFilter(src, args.filterName);

  return img.encodeJpg(processed, quality: 85);
}

// Background-whitening curve for the Clean filter, applied to the
// contrast-stretched luminance [v] (0..255).
//
// PRD: enhancement must NOT remove stamps, signatures, handwriting or faint
// marks. The old rule (`if (v > 185) v = 255`) snapped everything above 185 to
// pure white with a hard cliff, so faint pencil/light-gray marks that landed
// just above 185 after the stretch were erased. This curve instead:
//   • leaves everything at/below [kCleanKnee] untouched → faint marks survive,
//   • snaps only genuine near-white background (>= [kCleanWhite]) to pure white,
//   • eases the narrow band between the two up gently (no cliff).
const int kCleanKnee = 210;
const int kCleanWhite = 245;

@visibleForTesting
int cleanWhiten(int v) {
  if (v >= kCleanWhite) return 255;
  if (v <= kCleanKnee) return v;
  final t = (v - kCleanKnee) / (kCleanWhite - kCleanKnee); // 0..1 shoulder
  return (v + (255 - v) * t * t).round();
}

// ---------------------------------------------------------------------------
// Filter engine (colour-preserving)
// ---------------------------------------------------------------------------
//
// Core idea: estimate the paper/illumination per pixel (a heavily blurred,
// "ink-free" copy of the page), then divide each channel by it. This removes
// shadows and uneven light, turns the paper white and keeps the ink colour
// (stamps, signatures, highlights stay coloured). Filters differ in what they
// do after that normalisation.

@visibleForTesting
img.Image runFilter(img.Image src, String name) {
  switch (name) {
    case 'clean':
      return _normalized(src, contrast: 1.0, saturation: 1.0, sharpen: false);
    case 'magic':
      return _normalized(src, contrast: 1.35, saturation: 1.3, sharpen: true);
    case 'bw':
      return _bwFilter(src);
    case 'grayscale':
      return _grayFilter(src);
    case 'sharp':
      return _sharpOnly(src);
    case 'bright':
      return _brightFilter(src);
    default:
      return src;
  }
}

img.Image _rgb(img.Image src) =>
    src.numChannels == 3 && src.format == img.Format.uint8
        ? src
        : src.convert(format: img.Format.uint8, numChannels: 3);

/// Per-channel background (paper) estimate at full size, as RGB bytes.
Uint8List _background(img.Image rgb) {
  final w = rgb.width, h = rgb.height;
  // Work at ~1/12 scale: one cell covers more than a letter, so text drops out.
  final sw = (w / 12).round().clamp(8, w);
  final sh = (h / 12).round().clamp(8, h);
  var small = img.copyResize(rgb,
      width: sw, height: sh, interpolation: img.Interpolation.average);
  // Dilate (max filter) twice to erase dark ink, then blur to smooth.
  small = _maxFilter(_maxFilter(small));
  small = img.gaussianBlur(small, radius: 2);
  final big = img.copyResize(small,
      width: w, height: h, interpolation: img.Interpolation.linear);
  return big.getBytes(order: img.ChannelOrder.rgb);
}

img.Image _maxFilter(img.Image im) {
  final w = im.width, h = im.height;
  final b = im.getBytes(order: img.ChannelOrder.rgb);
  final o = Uint8List(b.length);
  for (var y = 0; y < h; y++) {
    for (var x = 0; x < w; x++) {
      for (var c = 0; c < 3; c++) {
        var m = 0;
        for (var dy = -1; dy <= 1; dy++) {
          final yy = (y + dy).clamp(0, h - 1);
          for (var dx = -1; dx <= 1; dx++) {
            final xx = (x + dx).clamp(0, w - 1);
            final v = b[(yy * w + xx) * 3 + c];
            if (v > m) m = v;
          }
        }
        o[(y * w + x) * 3 + c] = m;
      }
    }
  }
  return img.Image.fromBytes(
      width: w, height: h, bytes: o.buffer, numChannels: 3);
}

/// Divides by the paper estimate. Returns RGB bytes with white paper.
Uint8List _flatten(img.Image rgb) {
  final px = rgb.getBytes(order: img.ChannelOrder.rgb);
  final bg = _background(rgb);
  // Paper level (90th percentile of the estimated luminance). A real shadow
  // darkens paper by at most ~50%; anything darker is large dark content, not
  // shadow, so it is not brightened. Per-channel paper levels give a global
  // white balance (clamped), so a yellow lamp cast is neutralised.
  final lumHist = List<int>.filled(256, 0);
  final chHist = List.generate(3, (_) => List<int>.filled(256, 0));
  for (var i = 0; i + 2 < bg.length; i += 3 * 7) {
    lumHist[(bg[i] * 77 + bg[i + 1] * 151 + bg[i + 2] * 28) >> 8]++;
    for (var c = 0; c < 3; c++) {
      chHist[c][bg[i + c]]++;
    }
  }
  int p90(List<int> hist) {
    final n = hist.fold<int>(0, (a, b) => a + b);
    var acc = 0, v = 255;
    while (v > 0 && acc < n * 0.10) {
      acc += hist[v--];
    }
    return v < 1 ? 1 : v;
  }

  final paperLum = p90(lumHist);
  final floorLum = (paperLum * 0.5).round().clamp(30, 255);
  final wb = [
    for (var c = 0; c < 3; c++)
      (paperLum / p90(chHist[c])).clamp(0.85, 1.2).toDouble()
  ];
  final out = Uint8List(px.length);
  for (var i = 0; i + 2 < px.length; i += 3) {
    final r = bg[i], g = bg[i + 1], b = bg[i + 2];
    final lum = (r * 77 + g * 151 + b * 28) >> 8;
    var gain = 255.0 / (lum < floorLum ? floorLum : lum);
    // Strongly coloured background = content (banner, logo), not paper.
    final mx = r > g ? (r > b ? r : b) : (g > b ? g : b);
    final mn = r < g ? (r < b ? r : b) : (g < b ? g : b);
    var w = (1 - ((mx - mn) - 40) / 50).clamp(0.0, 1.0);
    // Same for the pixel itself: saturated ink/colour is left as captured.
    final pr = px[i], pg = px[i + 1], pb = px[i + 2];
    final pmx = pr > pg ? (pr > pb ? pr : pb) : (pg > pb ? pg : pb);
    final pmn = pr < pg ? (pr < pb ? pr : pb) : (pg < pb ? pg : pb);
    final wp = (1 - ((pmx - pmn) - 50) / 40).clamp(0.0, 1.0);
    if (wp < w) w = wp;
    gain = 1 + (gain - 1) * w;
    for (var c = 0; c < 3; c++) {
      final v = (px[i + c] * gain * (w == 1.0 ? wb[c] : 1.0)).round();
      out[i + c] = v > 255 ? 255 : v;
    }
  }
  return out;
}

int _clamp8(num v) => v < 0 ? 0 : (v > 255 ? 255 : v.round());

img.Image _normalized(img.Image src,
    {required double contrast,
    required double saturation,
    required bool sharpen}) {
  final rgb = _rgb(src);
  final w = rgb.width, h = rgb.height;
  final px = _flatten(rgb);

  // Black point: 1st percentile of luminance, so faint ink is kept.
  final hist = List<int>.filled(256, 0);
  for (var i = 0; i < px.length; i += 3) {
    hist[(px[i] * 77 + px[i + 1] * 151 + px[i + 2] * 28) >> 8]++;
  }
  final total = w * h;
  var lo = 0, acc = 0;
  while (lo < 100 && acc < total * 0.01) {
    acc += hist[lo++];
  }
  final range = (255 - lo).toDouble();

  // Build a lookup so the per-pixel cost is small.
  final lut = Uint8List(256);
  for (var v = 0; v < 256; v++) {
    var t = ((v - lo) / range).clamp(0.0, 1.0);
    if (contrast != 1.0) {
      t = (0.5 + (t - 0.5) * contrast).clamp(0.0, 1.0);
    }
    lut[v] = cleanWhiten((t * 255).round());
  }

  final out = Uint8List(px.length);
  for (var i = 0; i < px.length; i += 3) {
    var r = lut[px[i]], g = lut[px[i + 1]], b = lut[px[i + 2]];
    if (saturation != 1.0) {
      final l = (r * 77 + g * 151 + b * 28) >> 8;
      r = _clamp8(l + (r - l) * saturation);
      g = _clamp8(l + (g - l) * saturation);
      b = _clamp8(l + (b - l) * saturation);
    }
    out[i] = r;
    out[i + 1] = g;
    out[i + 2] = b;
  }
  var res = img.Image.fromBytes(
      width: w, height: h, bytes: out.buffer, numChannels: 3);
  if (sharpen) res = _unsharp(res);
  return res;
}

/// Light unsharp mask (3x3 kernel) for crisper text.
img.Image _unsharp(img.Image im) => img.convolution(im,
    filter: [0, -1, 0, -1, 5, -1, 0, -1, 0], div: 1, amount: 0.6);

img.Image _sharpOnly(img.Image src) => _unsharp(_rgb(src));

img.Image _brightFilter(img.Image src) {
  final rgb = _rgb(src);
  final px = rgb.getBytes(order: img.ChannelOrder.rgb);
  final lut = Uint8List(256);
  for (var v = 0; v < 256; v++) {
    // Gamma lift (1/1.5) plus a small contrast boost.
    final t = math.pow(v / 255, 1 / 1.5).toDouble();
    lut[v] = _clamp8(((t - 0.5) * 1.1 + 0.5) * 255);
  }
  final out = Uint8List(px.length);
  for (var i = 0; i < px.length; i++) {
    out[i] = lut[px[i]];
  }
  return img.Image.fromBytes(
      width: rgb.width, height: rgb.height, bytes: out.buffer, numChannels: 3);
}

img.Image _grayFilter(img.Image src) {
  final rgb = _rgb(src);
  final px = _flatten(rgb);
  final n = rgb.width * rgb.height;
  final out = Uint8List(n * 3);
  for (var i = 0; i < n; i++) {
    final l = (px[i * 3] * 77 + px[i * 3 + 1] * 151 + px[i * 3 + 2] * 28) >> 8;
    final v = cleanWhiten(l);
    out[i * 3] = out[i * 3 + 1] = out[i * 3 + 2] = v;
  }
  return img.Image.fromBytes(
      width: rgb.width, height: rgb.height, bytes: out.buffer, numChannels: 3);
}

/// Black/white with a local (shadow-proof) threshold: after the paper is
/// flattened to white, a pixel is ink when it is clearly darker than paper.
img.Image _bwFilter(img.Image src) {
  final rgb = _rgb(src);
  final px = _flatten(rgb);
  final n = rgb.width * rgb.height;
  final out = Uint8List(n * 3);
  for (var i = 0; i < n; i++) {
    final l = (px[i * 3] * 77 + px[i * 3 + 1] * 151 + px[i * 3 + 2] * 28) >> 8;
    final v = l < 168 ? 0 : 255;
    out[i * 3] = out[i * 3 + 1] = out[i * 3 + 2] = v;
  }
  return img.Image.fromBytes(
      width: rgb.width, height: rgb.height, bytes: out.buffer, numChannels: 3);
}

// ---------------------------------------------------------------------------
// Public API
// ---------------------------------------------------------------------------

abstract final class ImageFilters {
  // GPU-accelerated ColorFilter matrices for instant preview (no disk I/O).
  // ITU-R BT.601 luminance weights: 0.299R + 0.587G + 0.114B.
  // Bias values are in 0-255 scale. Formula: out = matrix × [R,G,B,A] + bias.
  static const Map<ImageFilter, ColorFilter?> _previewFilters = {
    ImageFilter.original: null,
    ImageFilter.grayscale: ColorFilter.matrix([
      0.299,
      0.587,
      0.114,
      0,
      0,
      0.299,
      0.587,
      0.114,
      0,
      0,
      0.299,
      0.587,
      0.114,
      0,
      0,
      0,
      0,
      0,
      1,
      0,
    ]),
    // Rough colour-preserving placeholders (real result replaces them).
    ImageFilter.clean: ColorFilter.matrix([
      1.25,
      0,
      0,
      0,
      10,
      0,
      1.25,
      0,
      0,
      10,
      0,
      0,
      1.25,
      0,
      10,
      0,
      0,
      0,
      1,
      0,
    ]),
    ImageFilter.magic: ColorFilter.matrix([
      1.5,
      -0.1,
      -0.1,
      0,
      5,
      -0.1,
      1.5,
      -0.1,
      0,
      5,
      -0.1,
      -0.1,
      1.5,
      0,
      5,
      0,
      0,
      0,
      1,
      0,
    ]),
    ImageFilter.bright: ColorFilter.matrix([
      1.15,
      0,
      0,
      0,
      25,
      0,
      1.15,
      0,
      0,
      25,
      0,
      0,
      1.15,
      0,
      25,
      0,
      0,
      0,
      1,
      0,
    ]),
    // Grayscale + 8× contrast centred at 128: approximates hard threshold
    ImageFilter.bw: ColorFilter.matrix([
      0.299 * 8,
      0.587 * 8,
      0.114 * 8,
      0,
      -896,
      0.299 * 8,
      0.587 * 8,
      0.114 * 8,
      0,
      -896,
      0.299 * 8,
      0.587 * 8,
      0.114 * 8,
      0,
      -896,
      0,
      0,
      0,
      1,
      0,
    ]),
  };

  /// GPU-based [ColorFilter] used as an *instant placeholder* while the
  /// accurate downscaled preview ([previewBytes]) computes. It is only a rough
  /// linear approximation — the real filtered bytes replace it once ready.
  /// Returns null for Original (render the image as-is).
  static ColorFilter? colorFilterFor(ImageFilter filter) =>
      _previewFilters[filter];

  /// Accurate WYSIWYG preview: runs the *same* algorithm as [apply] on a
  /// downscaled copy in a background isolate, returning encoded JPEG bytes.
  /// Matches the exported page (same Otsu/percentile behaviour) but is fast
  /// enough to show per filter selection. Falls back to the original bytes on
  /// error. [maxDim] caps the longest side of the preview.
  static Future<Uint8List> previewBytes(
    String inputPath,
    ImageFilter filter, {
    int maxDim = 1000,
  }) async {
    try {
      return await compute(
        _previewInIsolate,
        _PreviewArgs(
          inputPath: inputPath,
          filterName: filter.name,
          maxDim: maxDim,
        ),
      );
    } catch (e) {
      debugPrint('ImageFilters.previewBytes failed: $e');
      return File(inputPath).readAsBytes();
    }
  }

  /// Apply [filter] to [inputPath] in a background isolate.
  /// Returns [inputPath] unchanged for [ImageFilter.original].
  static Future<String> apply(String inputPath, ImageFilter filter) async {
    if (filter == ImageFilter.original) return inputPath;

    try {
      final tempDir = await getTemporaryDirectory();
      final baseName = p.basenameWithoutExtension(inputPath);
      final outPath = p.join(tempDir.path, '${baseName}_${filter.name}.jpg');

      return await compute(
        _applyFilterInIsolate,
        _FilterArgs(
          inputPath: inputPath,
          outputPath: outPath,
          filterName: filter.name,
        ),
      );
    } catch (e) {
      // Isolate failure (disk full, encode error): fall back to the original
      // so the enhance flow continues instead of throwing.
      debugPrint('ImageFilters.apply failed: $e');
      return inputPath;
    }
  }

  /// Apply the same [filter] to every path in parallel background isolates.
  static Future<List<String>> applyToAll(
      List<String> paths, ImageFilter filter) async {
    if (filter == ImageFilter.original) return paths;
    return Future.wait(paths.map((path) => apply(path, filter)));
  }
}
