import 'dart:io';
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:free_pdf_scanner/core/pdf/pdf_builder.dart';
import 'package:free_pdf_scanner/core/pdf/split_pages.dart';
import 'package:image/image.dart' as img;

void main() {
  test('splitPages starts a new document at each break', () {
    final pages = List.generate(10, (i) => 'p$i');
    final groups = splitPages(pages, {3});
    expect(groups.map((g) => g.length), [3, 7]);
    expect(groups[1].first, 'p3');
    expect(splitPages(pages, {}).single, pages);
    expect(splitPages(pages, {0, 99}).single, pages);
  });

  test('deleting a page keeps breaks on the same documents', () {
    expect(breaksAfterDelete({3}, 0, 9), {2});
    expect(breaksAfterDelete({3}, 3, 9), {3});
    expect(breaksAfterDelete({3}, 5, 9), {3});
    expect(breaksAfterDelete({1}, 0, 9), <int>{});
    expect(breaksAfterDelete({9}, 9, 9), <int>{});
  });

  test('size-capped preset keeps a 10-page PDF under 2 MB', () async {
    final dir = Directory.systemTemp.createTempSync('pdfcap');
    addTearDown(() => dir.deleteSync(recursive: true));
    // Noisy image: close to the worst case for JPEG.
    final rnd = Random(1);
    final noisy = img.Image(width: 1240, height: 1754);
    for (final px in noisy) {
      final v = 170 + rnd.nextInt(86);
      px.setRgb(v, v, v);
    }
    final page = File('${dir.path}/page.jpg')
      ..writeAsBytesSync(img.encodeJpg(noisy, quality: 95));
    final paths = List.filled(10, page.path);

    final capped = await PdfBuilder.buildBytes(
        imagePaths: paths, preset: CompressionPreset.under2mb);
    expect(capped.length, lessThanOrEqualTo(CompressionPreset.under2mb.maxBytes!));
  }, timeout: const Timeout(Duration(minutes: 5)));

  test('freePath does not overwrite an existing file', () {
    final dir = Directory.systemTemp.createTempSync('pdfname');
    addTearDown(() => dir.deleteSync(recursive: true));
    File('${dir.path}/a.pdf').createSync();
    expect(PdfBuilder.freePath(dir.path, 'a.pdf'), endsWith('a_2.pdf'));
  });
}
