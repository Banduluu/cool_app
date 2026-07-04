import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart' show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        return macos;
      case TargetPlatform.windows:
        return windows;
      case TargetPlatform.linux:
        return linux;
      case TargetPlatform.fuchsia:
        throw UnsupportedError('Firebase is not supported on Fuchsia.');
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyDAclonZ8wzk1uwPinaoP0Q9ZFikLjjNco',
    appId: '1:707813358336:android:78397a9f492aab5e2611e5',
    messagingSenderId: '707813358336',
    projectId: 'cool-app-20c5a',
    storageBucket: 'cool-app-20c5a.firebasestorage.app',
    authDomain: 'cool-app-20c5a.firebaseapp.com',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyDAclonZ8wzk1uwPinaoP0Q9ZFikLjjNco',
    appId: '1:707813358336:ios:78397a9f492aab5e2611e5',
    messagingSenderId: '707813358336',
    projectId: 'cool-app-20c5a',
    storageBucket: 'cool-app-20c5a.firebasestorage.app',
    authDomain: 'cool-app-20c5a.firebaseapp.com',
    iosClientId: '707813358336-android.apps.googleusercontent.com',
    iosBundleId: 'com.example.cool',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyDAclonZ8wzk1uwPinaoP0Q9ZFikLjjNco',
    appId: '1:707813358336:macos:78397a9f492aab5e2611e5',
    messagingSenderId: '707813358336',
    projectId: 'cool-app-20c5a',
    storageBucket: 'cool-app-20c5a.firebasestorage.app',
    authDomain: 'cool-app-20c5a.firebaseapp.com',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyDAclonZ8wzk1uwPinaoP0Q9ZFikLjjNco',
    appId: '1:707813358336:windows:78397a9f492aab5e2611e5',
    messagingSenderId: '707813358336',
    projectId: 'cool-app-20c5a',
    storageBucket: 'cool-app-20c5a.firebasestorage.app',
    authDomain: 'cool-app-20c5a.firebaseapp.com',
  );

  static const FirebaseOptions linux = FirebaseOptions(
    apiKey: 'AIzaSyDAclonZ8wzk1uwPinaoP0Q9ZFikLjjNco',
    appId: '1:707813358336:linux:78397a9f492aab5e2611e5',
    messagingSenderId: '707813358336',
    projectId: 'cool-app-20c5a',
    storageBucket: 'cool-app-20c5a.firebasestorage.app',
    authDomain: 'cool-app-20c5a.firebaseapp.com',
  );

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyDAclonZ8wzk1uwPinaoP0Q9ZFikLjjNco',
    appId: '1:707813358336:android:78397a9f492aab5e2611e5',
    messagingSenderId: '707813358336',
    projectId: 'cool-app-20c5a',
    storageBucket: 'cool-app-20c5a.firebasestorage.app',
    authDomain: 'cool-app-20c5a.firebaseapp.com',
  );
}
