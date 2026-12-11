// test/core/config/remote_config_service_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:free_pdf_scanner/core/config/remote_config_service.dart';

import 'remote_config_service_test.mocks.dart';

@GenerateMocks([FirebaseRemoteConfig])
void main() {
  group('RemoteConfigService', () {
    late MockFirebaseRemoteConfig mockRc;
    late RemoteConfigService svc;

    setUp(() {
      mockRc = MockFirebaseRemoteConfig();
      svc = RemoteConfigService(mockRc);
    });

    test('enableBatchScan returns remote config value', () {
      when(mockRc.getBool('enable_batch_scan')).thenReturn(false);
      expect(svc.enableBatchScan, false);
    });

    test('enableAiClean returns false by default', () {
      when(mockRc.getBool('enable_ai_clean')).thenReturn(false);
      expect(svc.enableAiClean, false);
    });
  });
}
