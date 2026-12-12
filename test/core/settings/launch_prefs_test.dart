import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:free_pdf_scanner/core/settings/launch_prefs.dart';

void main() {
  Future<LaunchPrefs> make([Map<String, Object> init = const {}]) async {
    SharedPreferences.setMockInitialValues(init);
    return LaunchPrefs(await SharedPreferences.getInstance());
  }

  test('mặc định tắt cả hai, chưa hỏi', () async {
    final p = await make();
    expect(p.autoCamera, false);
    expect(p.autoBatch, false);
    expect(p.asked, false);
    expect(p.target, LaunchTarget.none);
  });

  test('bật camera thì target là camera, lưu qua lần đọc sau', () async {
    final p = await make();
    await p.setAutoCamera(true);
    expect(p.target, LaunchTarget.camera);
  });

  test('bật quét lô ưu tiên hơn camera', () async {
    final p = await make();
    await p.setAutoCamera(true);
    await p.setAutoBatch(true);
    expect(p.target, LaunchTarget.batch);
  });

  test('markAsked ghi nhớ đã hỏi', () async {
    final p = await make();
    await p.markAsked();
    expect(p.asked, true);
  });
}
