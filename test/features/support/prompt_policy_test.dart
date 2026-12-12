import 'package:flutter_test/flutter_test.dart';
import 'package:free_pdf_scanner/core/support/prompt_policy.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<PromptPolicy> _policy(DateTime Function() now) async {
  SharedPreferences.setMockInitialValues({});
  return PromptPolicy(await SharedPreferences.getInstance(), now: now);
}

void main() {
  test('first export asks for a rating once, then donate from export 2',
      () async {
    var t = DateTime(2026, 12, 12);
    final p = await _policy(() => t);
    expect(await p.onExportSuccess(), SupportPrompt.rate);
    expect(await p.onExportSuccess(), SupportPrompt.donate);
  });

  test('donate is not shown again within 7 days / 5 exports', () async {
    var t = DateTime(2026, 12, 12);
    final p = await _policy(() => t);
    await p.onExportSuccess(); // rate
    await p.onExportSuccess(); // donate (export 2)
    for (var i = 0; i < 6; i++) {
      expect(await p.onExportSuccess(), SupportPrompt.none); // same day
    }
    t = t.add(const Duration(days: 8));
    expect(await p.onExportSuccess(), SupportPrompt.donate);
  });

  test('enough days but fewer than 5 exports: still waits', () async {
    var t = DateTime(2026, 12, 12);
    final p = await _policy(() => t);
    await p.onExportSuccess();
    await p.onExportSuccess(); // donate at export 2
    t = t.add(const Duration(days: 30));
    expect(await p.onExportSuccess(), SupportPrompt.none); // export 3
  });
}
