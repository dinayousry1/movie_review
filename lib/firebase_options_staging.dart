// Firebase options for the staging flavor (com.example.abc.staging) in project
// `abcd-adc2c`. Regenerate with:
// flutterfire configure --project=abcd-adc2c --out=lib/firebase_options_staging.dart --android-package-name=com.example.abc.staging

import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart' show TargetPlatform, defaultTargetPlatform, kIsWeb;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) return android;
    throw UnsupportedError(
      'Firebase is only configured for Android.\n'
      'Run `flutterfire configure` to add the other platforms.',
    );
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyB4V0PEl6XOBL_FDMt3YSiEShebZnDP7C4',
    appId: '1:312799015793:android:70a708fb840711f8357cd0',
    messagingSenderId: '312799015793',
    projectId: 'abcd-adc2c',
    storageBucket: 'abcd-adc2c.firebasestorage.app',
  );
}
