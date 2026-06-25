import 'dart:io';
import 'package:image/image.dart' as img;
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

enum ImageFilter { original, clean, bw, grayscale }

abstract final class ImageFilters {
  /// Apply [filter] to the image at [inputPath], save to temp dir, return new path.
  /// For [ImageFilter.original], returns [inputPath] unchanged (no I/O).
  static Future<String> apply(String inputPath, ImageFilter filter) async {
    if (filter == ImageFilter.original) return inputPath;

    final bytes = await File(inputPath).readAsBytes();
    final src = img.decodeImage(bytes);
    if (src == null) return inputPath; // undecodable — return original

    final img.Image processed;
    switch (filter) {
      case ImageFilter.clean:
        processed = _applyClean(src);
      case ImageFilter.bw:
        processed = _applyBW(src);
      case ImageFilter.grayscale:
        processed = _applyGrayscale(src);
      case ImageFilter.original:
        return inputPath; // unreachable — handled above
    }

    final tempDir = await getTemporaryDirectory();
    final baseName = p.basenameWithoutExtension(inputPath);
    final outPath = p.join(tempDir.path, '${baseName}_${filter.name}.jpg');
    await File(outPath).writeAsBytes(img.encodeJpg(processed, quality: 92));
    return outPath;
  }

  /// Apply the same [filter] to every path; returns processed list.
  /// For [ImageFilter.original], returns [paths] unchanged.
  static Future<List<String>> applyToAll(
      List<String> paths, ImageFilter filter) async {
    if (filter == ImageFilter.original) return paths;
    return Future.wait(paths.map((path) => apply(path, filter)));
  }

  // ---------------------------------------------------------------------------
  // Private filter implementations
  // ---------------------------------------------------------------------------

  /// Clean: grayscale → contrast boost → soft whitening of near-white pixels.
  /// Preserves stamps, ink marks, and handwriting by using a gentle threshold
  /// only on pixels that are already bright (≥ 200 luminance).
  static img.Image _applyClean(img.Image src) {
    // Step 1: convert to grayscale
    final gray = img.grayscale(src);

    // Step 2: contrast boost — lift blacks slightly, pull whites up hard.
    // adjustColor: blacks = 0 lift, whites = 1.0 (max). contrast > 1 stretches.
    final boosted = img.adjustColor(gray, contrast: 1.35, brightness: 1.05);

    // Step 3: background whitening — pixels whose luminance (r channel of gray
    // image = luminance) is ≥ 200 are pushed to 255. Darker pixels (ink,
    // stamps, handwriting) are left untouched.
    final width = boosted.width;
    final height = boosted.height;
    final out = img.Image(width: width, height: height);
    for (int y = 0; y < height; y++) {
      for (int x = 0; x < width; x++) {
        final px = boosted.getPixel(x, y);
        final lum = px.r.toInt(); // grayscale → r == g == b == lum
        final outLum = lum >= 200 ? 255 : lum;
        out.setPixelRgb(x, y, outLum, outLum, outLum);
      }
    }
    return out;
  }

  /// B&W: grayscale then hard threshold at 128.
  /// Pixels ≥ 128 → white; below → black. Stamps and ink survive.
  static img.Image _applyBW(img.Image src) {
    final gray = img.grayscale(src);
    final width = gray.width;
    final height = gray.height;
    final out = img.Image(width: width, height: height);
    for (int y = 0; y < height; y++) {
      for (int x = 0; x < width; x++) {
        final lum = gray.getPixel(x, y).r.toInt();
        final v = lum >= 128 ? 255 : 0;
        out.setPixelRgb(x, y, v, v, v);
      }
    }
    return out;
  }

  /// Grayscale: desaturate only — no contrast change, no thresholding.
  static img.Image _applyGrayscale(img.Image src) {
    return img.grayscale(src);
  }
}
