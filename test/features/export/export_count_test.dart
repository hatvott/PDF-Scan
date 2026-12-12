import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:free_pdf_scanner/core/config/app_flags.dart';
import 'package:free_pdf_scanner/core/iap/trial_quota.dart';
import 'package:free_pdf_scanner/core/l10n/generated/app_localizations.dart';
import 'package:free_pdf_scanner/core/pdf/pdf_builder.dart';
import 'package:free_pdf_scanner/core/providers/core_providers.dart';
import 'package:free_pdf_scanner/features/export/export_provider.dart';
import 'package:free_pdf_scanner/features/export/export_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Export session without PDF building or the settings box.
class _FakeExport extends ExportSession {
  _FakeExport({required this.succeed});
  final bool succeed;

  @override
  ExportState build() => const ExportState(
      groups: [],
      preset: CompressionPreset.balanced,
      status: ExportStatus.idle);

  @override
  void init(List<List<String>> groups) => state = ExportState(
      groups: groups,
      preset: CompressionPreset.balanced,
      status: ExportStatus.idle);

  @override
  Future<List<String>?> buildPdfs() async {
    if (!succeed) return null;
    state = state.copyWith(status: ExportStatus.done, pdfPaths: ['a.pdf']);
    return ['a.pdf'];
  }
}

Future<ProviderContainer> _pump(WidgetTester tester,
    {required bool succeed, required bool paywall}) async {
  SharedPreferences.setMockInitialValues({});
  final prefs = await SharedPreferences.getInstance();
  await tester.pumpWidget(ProviderScope(
    overrides: [
      sharedPrefsProvider.overrideWithValue(prefs),
      paywallEnabledProvider.overrideWithValue(paywall),
      exportSessionProvider.overrideWith(() => _FakeExport(succeed: succeed)),
    ],
    child: const MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: ExportScreen(groups: [
        ['p1', 'p2', 'p3'],
        ['p4', 'p5'],
      ]),
    ),
  ));
  await tester.pump();
  return ProviderScope.containerOf(tester.element(find.byType(ExportScreen)));
}

void main() {
  testWidgets('opening the export screen does not count pages (batch not '
      'confirmed)', (tester) async {
    final c = await _pump(tester, succeed: true, paywall: true);
    expect(c.read(trialQuotaProvider), 0);
  });

  testWidgets('confirming the export counts every page of the batch',
      (tester) async {
    final c = await _pump(tester, succeed: true, paywall: true);
    await tester.tap(find.text('Save & Share'));
    await tester.pumpAndSettle();
    expect(c.read(trialQuotaProvider), 5);
    // First export: rating prompt only, no donate card yet.
    expect(find.byKey(const ValueKey('donate_card')), findsNothing);
  });

  testWidgets('a failed export counts nothing', (tester) async {
    final c = await _pump(tester, succeed: false, paywall: true);
    await tester.tap(find.text('Save & Share'));
    await tester.pumpAndSettle();
    expect(c.read(trialQuotaProvider), 0);
  });

  testWidgets('paywall off: export counts nothing', (tester) async {
    final c = await _pump(tester, succeed: true, paywall: false);
    await tester.tap(find.text('Save & Share'));
    await tester.pumpAndSettle();
    expect(c.read(trialQuotaProvider), 0);
  });
}
