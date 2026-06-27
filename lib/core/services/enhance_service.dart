// lib/core/services/enhance_service.dart
import 'dart:typed_data';
import 'package:image/image.dart' as img;

enum EnhanceFilter { original, auto, sharpen, bw, grayscale }

class EnhanceService {
  /// Returns processed image bytes (JPEG). Returns input unchanged for [EnhanceFilter.original].
  Future<Uint8List> apply(Uint8List inputJpeg, EnhanceFilter filter) async {
    if (filter == EnhanceFilter.original) return inputJpeg;

    final image = img.decodeImage(inputJpeg);
    if (image == null) return inputJpeg;

    final processed = switch (filter) {
      EnhanceFilter.auto      => _autoEnhance(image),
      EnhanceFilter.sharpen   => _sharpen(image),
      EnhanceFilter.bw        => _toBW(image),
      EnhanceFilter.grayscale => img.grayscale(image),
      EnhanceFilter.original  => image,
    };

    return Uint8List.fromList(img.encodeJpg(processed, quality: 92));
  }

  img.Image _autoEnhance(img.Image input) => img.adjustColor(
    input,
    contrast: 1.45,
    brightness: 1.05,
    saturation: 0.0,
  );

  img.Image _sharpen(img.Image input) => img.convolution(input, filter: [
    0, -1,  0,
   -1,  5, -1,
    0, -1,  0,
  ]);

  img.Image _toBW(img.Image input) {
    final gray = img.grayscale(input);
    return img.adjustColor(gray, contrast: 1.6);
  }
}
