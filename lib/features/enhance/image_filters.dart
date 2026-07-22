import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';
import 'package:image/image.dart' as img;
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

enum ImageFilter { original, clean, bw, grayscale }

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

  final img.Image processed;
  switch (args.filterName) {
    case 'clean':
      processed = _cleanFilter(src);
    case 'bw':
      processed = _bwFilter(src);
    case 'grayscale':
      processed = img.grayscale(src);
    default:
      return args.inputPath;
  }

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

  final img.Image processed;
  switch (args.filterName) {
    case 'clean':
      processed = _cleanFilter(src);
    case 'bw':
      processed = _bwFilter(src);
    case 'grayscale':
      processed = img.grayscale(src);
    default:
      processed = src; // original — return the (downscaled) source as-is
  }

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

// Auto-level + gentle background whitening.
// Pass 1: histogram → 3rd/97th percentile for contrast stretch.
// Pass 2: normalize luminance, then whiten the background via [cleanWhiten]
//         (faint marks preserved; only near-white background snaps to white).
img.Image _cleanFilter(img.Image src) {
  final gray = img.grayscale(src);
  final w = gray.width;
  final h = gray.height;
  final total = w * h;

  final hist = List<int>.filled(256, 0);
  for (int y = 0; y < h; y++) {
    for (int x = 0; x < w; x++) {
      hist[gray.getPixel(x, y).r.toInt()]++;
    }
  }

  int lo = 0, acc = 0;
  while (lo < 254 && acc < total * 0.03) {
    acc += hist[lo++];
  }
  int hi = 255;
  acc = 0;
  while (hi > 1 && acc < total * 0.03) {
    acc += hist[hi--];
  }
  final range = (hi - lo).clamp(1, 255).toDouble();

  final out = img.Image(width: w, height: h);
  for (int y = 0; y < h; y++) {
    for (int x = 0; x < w; x++) {
      final lum = gray.getPixel(x, y).r.toInt();
      final stretched = ((lum - lo) * 255 / range).clamp(0, 255).toInt();
      final v = cleanWhiten(stretched);
      out.setPixelRgb(x, y, v, v, v);
    }
  }
  return out;
}

// Otsu's method for optimal black/white threshold — adapts to each image's
// histogram rather than using a fixed 128 cutoff.
img.Image _bwFilter(img.Image src) {
  final gray = img.grayscale(src);
  final w = gray.width;
  final h = gray.height;
  final total = w * h;

  final hist = List<int>.filled(256, 0);
  for (int y = 0; y < h; y++) {
    for (int x = 0; x < w; x++) {
      hist[gray.getPixel(x, y).r.toInt()]++;
    }
  }

  double sum = 0;
  for (int i = 0; i < 256; i++) {
    sum += i * hist[i];
  }
  double sumB = 0, wB = 0, maxVar = 0;
  int threshold = 128;
  for (int t = 0; t < 256; t++) {
    wB += hist[t];
    if (wB == 0) continue;
    final wF = total - wB;
    if (wF == 0) break;
    sumB += t * hist[t];
    final mB = sumB / wB;
    final mF = (sum - sumB) / wF;
    final variance = wB * wF * (mB - mF) * (mB - mF);
    if (variance > maxVar) {
      maxVar = variance;
      threshold = t;
    }
  }

  final out = img.Image(width: w, height: h);
  for (int y = 0; y < h; y++) {
    for (int x = 0; x < w; x++) {
      final v = gray.getPixel(x, y).r.toInt() >= threshold ? 255 : 0;
      out.setPixelRgb(x, y, v, v, v);
    }
  }
  return out;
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
      0.299, 0.587, 0.114, 0, 0,
      0.299, 0.587, 0.114, 0, 0,
      0.299, 0.587, 0.114, 0, 0,
      0,     0,     0,     1, 0,
    ]),
    // Grayscale + 1.4× contrast centred at 128: out = 1.4*gray - 51
    ImageFilter.clean: ColorFilter.matrix([
      0.299 * 1.4, 0.587 * 1.4, 0.114 * 1.4, 0, -51,
      0.299 * 1.4, 0.587 * 1.4, 0.114 * 1.4, 0, -51,
      0.299 * 1.4, 0.587 * 1.4, 0.114 * 1.4, 0, -51,
      0,           0,           0,           1, 0,
    ]),
    // Grayscale + 8× contrast centred at 128: approximates hard threshold
    ImageFilter.bw: ColorFilter.matrix([
      0.299 * 8, 0.587 * 8, 0.114 * 8, 0, -896,
      0.299 * 8, 0.587 * 8, 0.114 * 8, 0, -896,
      0.299 * 8, 0.587 * 8, 0.114 * 8, 0, -896,
      0,         0,         0,         1, 0,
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
