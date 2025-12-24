import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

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
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for linux - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyCP_J18v6w7lMG2AjSsSrZYw2YW5oNLVcI',
    appId: '1:377101539656:android:c4047cea5eeb95bc583b7d',
    messagingSenderId: '377101539656',
    projectId: 'ai-tutor-outh',
    storageBucket: 'ai-tutor-outh.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyCP_J18v6w7lMG2AjSsSrZYw2YW5oNLVcI',
    appId: '1:377101539656:android:c4047cea5eeb95bc583b7d',
    messagingSenderId: '377101539656',
    projectId: 'ai-tutor-outh',
    storageBucket: 'ai-tutor-outh.firebasestorage.app',
  );

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyCP_J18v6w7lMG2AjSsSrZYw2YW5oNLVcI',
    appId: '1:377101539656:android:c4047cea5eeb95bc583b7d',
    messagingSenderId: '377101539656',
    projectId: 'ai-tutor-outh',
    storageBucket: 'ai-tutor-outh.firebasestorage.app',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyCP_J18v6w7lMG2AjSsSrZYw2YW5oNLVcI',
    appId: '1:377101539656:android:c4047cea5eeb95bc583b7d',
    messagingSenderId: '377101539656',
    projectId: 'ai-tutor-outh',
    storageBucket: 'ai-tutor-outh.firebasestorage.app',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyCP_J18v6w7lMG2AjSsSrZYw2YW5oNLVcI',
    appId: '1:377101539656:android:c4047cea5eeb95bc583b7d',
    messagingSenderId: '377101539656',
    projectId: 'ai-tutor-outh',
    storageBucket: 'ai-tutor-outh.firebasestorage.app',
  );
}
