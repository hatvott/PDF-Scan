import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:free_pdf_scanner/features/scan/platform/ios_scanner_channel.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel('com.vhs.freepdfscanner/scanner');
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

  void mock(Future<Object?> Function(MethodCall) handler) =>
      messenger.setMockMethodCallHandler(channel, handler);

  tearDown(() => messenger.setMockMethodCallHandler(channel, null));

  test('returns the page paths in order', () async {
    mock((c) async => ['/t/page_001.jpg', '/t/page_002.jpg']);
    expect(await IosScannerChannel.startScan(),
        ['/t/page_001.jpg', '/t/page_002.jpg']);
  });

  test('cuts the result to maxPages (remaining trial pages)', () async {
    mock((c) async => ['/a.jpg', '/b.jpg', '/c.jpg']);
    expect(await IosScannerChannel.startScan(maxPages: 2), ['/a.jpg', '/b.jpg']);
  });

  test('empty list means the user cancelled', () async {
    mock((c) async => <String>[]);
    expect(await IosScannerChannel.startScan(), isEmpty);
  });

  test('native failure surfaces as PlatformException', () async {
    mock((c) async =>
        throw PlatformException(code: 'scan_failed', message: 'boom'));
    expect(IosScannerChannel.startScan(), throwsA(isA<PlatformException>()));
  });
}
