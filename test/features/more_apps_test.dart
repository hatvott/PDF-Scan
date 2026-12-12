import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:free_pdf_scanner/core/l10n/generated/app_localizations.dart';
import 'package:free_pdf_scanner/features/crosspromo/more_apps_card.dart';
import 'package:free_pdf_scanner/features/crosspromo/more_apps_screen.dart';
import 'package:free_pdf_scanner/features/crosspromo/vhs_apps.dart';

Widget _wrap(Widget child, String lang) => MaterialApp(
      locale: Locale(lang),
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      home: child,
    );

const _json = '{"currentAppId":"a","apps":['
    '{"id":"a","name":"Self"},'
    '{"id":"b","name":"Other","desc_en":"En text","desc_vi":"Chữ vi"}]}';

void main() {
  test('parseVhsLinks reads links and survives bad input', () {
    final l = parseVhsLinks('{"communityUrl":" https://x.vn ","shareUrl":""}');
    expect(l.community, 'https://x.vn');
    expect(l.share, '');
    expect(parseVhsLinks('bad').community, '');
  });

  testWidgets('community join hidden without link, shown with link', (t) async {
    await t.pumpWidget(_wrap(
        MoreAppsScreen(loader: () async => [], linksLoader: () async => const VhsLinks()), 'en'));
    await t.pumpAndSettle();
    expect(find.byKey(const Key('communityShare')), findsOneWidget);
    expect(find.byKey(const Key('communityRate')), findsOneWidget);
    expect(find.byKey(const Key('communityJoin')), findsNothing);
    await t.pumpWidget(_wrap(
        MoreAppsScreen(
            loader: () async => [],
            linksLoader: () async => const VhsLinks(community: 'https://x.vn')),
        'vi'));
    await t.pumpAndSettle();
    expect(find.byKey(const Key('communityJoin')), findsOneWidget);
    expect(find.text('Tham gia cộng đồng VHS'), findsOneWidget);
  });

  test('parse drops current app and survives bad input', () {
    final apps = parseVhsApps(_json);
    expect(apps.map((e) => e.id), ['b']);
    expect(parseVhsApps('not json'), isEmpty);
  });

  testWidgets('empty list shows empty text (en)', (t) async {
    await t.pumpWidget(_wrap(MoreAppsScreen(loader: () async => []), 'en'));
    await t.pumpAndSettle();
    expect(find.byKey(const Key('moreAppsEmpty')), findsOneWidget);
    expect(find.text('Free apps from VHS'), findsOneWidget);
  });

  testWidgets('lists other app with vi description', (t) async {
    await t.pumpWidget(
        _wrap(MoreAppsScreen(loader: () async => parseVhsApps(_json)), 'vi'));
    await t.pumpAndSettle();
    expect(find.text('Other'), findsOneWidget);
    expect(find.text('Chữ vi'), findsOneWidget);
    expect(find.text('Ứng dụng miễn phí từ VHS'), findsOneWidget);
  });

  testWidgets('card hidden when list empty', (t) async {
    await t.pumpWidget(_wrap(MoreAppsCard(loader: () async => []), 'en'));
    await t.pumpAndSettle();
    expect(find.byType(ListTile), findsNothing);
  });
}
