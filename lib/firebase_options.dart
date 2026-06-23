import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) return web;
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      default:
        return android;
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyBzCOopYcvlMju_cBwc2ENPSSim6wYB9Ag',
    authDomain: 'ea-store-fa5cb.firebaseapp.com',
    databaseURL: 'https://ea-store-fa5cb-default-rtdb.firebaseio.com',
    projectId: 'ea-store-fa5cb',
    storageBucket: 'ea-store-fa5cb.firebasestorage.app',
    messagingSenderId: '209664888387',
    appId: '1:209664888387:web:d7ba439f5e5fea92cd4ef6',
    measurementId: 'G-YMQQH1LBVJ',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyBzCOopYcvlMju_cBwc2ENPSSim6wYB9Ag',
    databaseURL: 'https://ea-store-fa5cb-default-rtdb.firebaseio.com',
    projectId: 'ea-store-fa5cb',
    storageBucket: 'ea-store-fa5cb.firebasestorage.app',
    messagingSenderId: '209664888387',
    appId: '1:209664888387:web:d7ba439f5e5fea92cd4ef6',
  );
}
