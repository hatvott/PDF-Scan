// ignore_for_file: avoid_print
// Đo thời gian 10 trang 3000x4000 tổng hợp (chạy tay: flutter test test/bench).
import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:free_pdf_scanner/core/image/auto_straighten.dart';
import 'package:free_pdf_scanner/core/pdf/pdf_builder.dart';

void main() {
  test('bench 10 pages', () async {
    final dir = Directory.systemTemp.createTempSync('bench');
    final paths = <String>[];
    for (var i = 0; i < 10; i++) {
      final im = img.Image(width: 3000, height: 4000);
      img.fill(im, color: img.ColorRgb8(255, 255, 255));
      for (var y = 200; y < 3800; y += 60) {
        img.fillRect(im, x1: 300, y1: y, x2: 2700, y2: y + 14, color: img.ColorRgb8(20, 20, 20));
      }
      final f = File('${dir.path}/p$i.jpg')..writeAsBytesSync(img.encodeJpg(im, quality: 92));
      paths.add(f.path);
    }
    var sw = Stopwatch()..start();
    for (final p in paths) { await AutoStraighten.straightenFile(p); }
    print('BENCH straighten tuần tự 10 trang: ${sw.elapsedMilliseconds} ms');
    sw = Stopwatch()..start();
    await Future.wait([for (final p in paths) AutoStraighten.straightenFile(p)]);
    print('BENCH straighten song song: ${sw.elapsedMilliseconds} ms');
    sw = Stopwatch()..start();
    await PdfBuilder.buildBytes(imagePaths: paths, preset: CompressionPreset.balanced);
    print('BENCH xuất Balanced 10 trang: ${sw.elapsedMilliseconds} ms');
    sw = Stopwatch()..start();
    await PdfBuilder.buildBytes(imagePaths: paths, preset: CompressionPreset.under2mb);
    print('BENCH xuất dưới 2MB 10 trang: ${sw.elapsedMilliseconds} ms');
    dir.deleteSync(recursive: true);
  }, skip: Platform.environment['BENCH'] == null ? 'đặt BENCH=1 để chạy' : false, timeout: const Timeout(Duration(minutes: 5)));
}
