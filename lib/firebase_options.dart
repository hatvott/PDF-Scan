// GENERATED FILE — run: flutterfire configure
// Replace with actual values from: dart pub global activate flutterfire_cli && flutterfire configure
import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) throw UnsupportedError('Web not supported.');
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      default:
        throw UnsupportedError('Unsupported platform.');
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyBunXdOheyWYVMDv70v7CaowF0B-wBieqk',
    appId: '1:796545714524:android:8869772f2c793b26905999',
    messagingSenderId: '796545714524',
    projectId: 'pdf-scan-9c9d0',
    storageBucket: 'pdf-scan-9c9d0.firebasestorage.app',
  );

  // iOS: add GoogleService-Info.plist via Firebase Console → iOS app registration
  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'REPLACE_IOS_API_KEY',
    appId: 'REPLACE_IOS_APP_ID',
    messagingSenderId: '796545714524',
    projectId: 'pdf-scan-9c9d0',
    storageBucket: 'pdf-scan-9c9d0.firebasestorage.app',
    iosClientId: 'REPLACE_IOS_CLIENT_ID',
    iosBundleId: 'com.vhs.freepdfscanner',
  );
}
