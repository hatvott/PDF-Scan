import 'dart:io';
import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:free_pdf_scanner/core/ocr/ocr_service.dart';
import 'package:free_pdf_scanner/core/pdf/pdf_builder.dart';
import 'package:image/image.dart' as img;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('PDF with OCR text layer builds and is larger than without', () async {
    final dir = Directory.systemTemp.createTempSync('pdfocr');
    addTearDown(() => dir.deleteSync(recursive: true));
    final image = img.Image(width: 600, height: 800);
    img.fill(image, color: img.ColorRgb8(240, 240, 240));
    final f = File('${dir.path}/p.jpg')..writeAsBytesSync(img.encodeJpg(image));
    final ocr = [
      const OcrPage(width: 600, height: 800, lines: [
        OcrLine('Hóa đơn tiền điện', Rect.fromLTWH(50, 60, 300, 40)),
        OcrLine('Tổng cộng 1.250.000', Rect.fromLTWH(50, 120, 300, 30)),
      ])
    ];
    final plain = await PdfBuilder.buildBytes(
        imagePaths: [f.path], preset: CompressionPreset.balanced);
    final searchable = await PdfBuilder.buildBytes(
        imagePaths: [f.path], preset: CompressionPreset.balanced, ocr: ocr);
    expect(String.fromCharCodes(searchable.take(5)), '%PDF-');
    expect(searchable.length, greaterThan(plain.length));
  });
}
