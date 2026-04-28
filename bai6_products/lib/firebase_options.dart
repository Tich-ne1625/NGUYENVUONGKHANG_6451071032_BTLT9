import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;

/// `flutter run -t lib/main.dart`
class DefaultFirebaseOptions {
  static const FirebaseOptions web = FirebaseOptions(
    apiKey: "AIzaSyDoLEX9IPhuTrFePoCCAoAx_H0_8M2aqzE",
    authDomain: "btlt9-vuongkhang.firebaseapp.com",
    projectId: "btlt9-vuongkhang",
    storageBucket: "btlt9-vuongkhang.firebasestorage.app",
    messagingSenderId: "762011023730",
    appId: "1:762011023730:web:74aa619ce470e29c8885eb",
  );

  static FirebaseOptions get currentPlatform {
    return web;
  }
}
