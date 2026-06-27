// test/core/services/points_service_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:free_pdf_scanner/core/services/points_service.dart';
import 'package:free_pdf_scanner/core/config/remote_config_service.dart';

import 'points_service_test.mocks.dart';

@GenerateMocks([RemoteConfigService])
void main() {
  group('PointsNotifier', () {
    late SharedPreferences prefs;
    late MockRemoteConfigService rc;

    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      prefs = await SharedPreferences.getInstance();
      rc = MockRemoteConfigService();
      when(rc.installBonus).thenReturn(100);
      when(rc.pageCost).thenReturn(1);
      when(rc.lowThreshold).thenReturn(10);
    });

    test('initial state is installBonus when no saved value', () {
      final notifier = PointsNotifier(prefs, rc);
      expect(notifier.state, 100);
    });

    test('restores saved value from SharedPreferences', () async {
      await prefs.setInt('scan_points', 42);
      final notifier = PointsNotifier(prefs, rc);
      expect(notifier.state, 42);
    });

    test('canScan returns true when points >= pages * pageCost', () {
      final notifier = PointsNotifier(prefs, rc);
      expect(notifier.canScan(50), true);
      expect(notifier.canScan(100), true);
      expect(notifier.canScan(101), false);
    });

    test('deductForScan reduces points and persists', () async {
      final notifier = PointsNotifier(prefs, rc);
      await notifier.deductForScan(3);
      expect(notifier.state, 97);
      expect(prefs.getInt('scan_points'), 97);
    });

    test('addPoints increases points and persists', () async {
      final notifier = PointsNotifier(prefs, rc);
      await notifier.addPoints(30);
      expect(notifier.state, 130);
      expect(prefs.getInt('scan_points'), 130);
    });

    test('deductForScan clamps to 0 — never negative', () async {
      SharedPreferences.setMockInitialValues({'scan_points': 2});
      prefs = await SharedPreferences.getInstance();
      final notifier = PointsNotifier(prefs, rc);
      await notifier.deductForScan(5);
      expect(notifier.state, 0);
    });

    test('isLow returns true when points < lowThreshold', () async {
      SharedPreferences.setMockInitialValues({'scan_points': 9});
      final freshPrefs = await SharedPreferences.getInstance();
      final notifier = PointsNotifier(freshPrefs, rc);
      expect(notifier.isLow, true);
    });
  });
}
