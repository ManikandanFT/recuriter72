import 'package:firebase_core/firebase_core.dart';

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    return const FirebaseOptions(
      apiKey: "AIzaSyAnrX1Jr4d8EG4BoEK9tWKEnRQA_vdO0IQ", // Find in Firebase Console > Project settings > Android app
      appId: "1:894071490800:android:83e61f1b0eb98a53ef9a35",   // Also from Firebase Console
      messagingSenderId: "894071490800", // Your project number
      projectId: "talentforce-recruiter",
      // storageBucket: "YOUR_STORAGE_BUCKET_HERE", // optional
    );
  }
}