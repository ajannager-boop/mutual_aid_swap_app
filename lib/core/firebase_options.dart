import 'package:firebase_core/firebase_core.dart';

/// Firebase Web uygulama ayarları.
/// Firebase Console -> Proje Ayarları -> Web uygulaması'ndan
/// gerçek değerleri buraya kopyalayın.
class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform => const FirebaseOptions(
        apiKey: 'PLACEHOLDER_API_KEY',
        authDomain: 'PLACEHOLDER.firebaseapp.com',
        projectId: 'PLACEHOLDER_PROJECT_ID',
        storageBucket: 'PLACEHOLDER.appspot.com',
        messagingSenderId: '000000000000',
        appId: '1:000000000000:web:PLACEHOLDER',
      );
}