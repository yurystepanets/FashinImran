import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyCLB7r6e9h68oPW1UvVgS1500tE6EgcceQ",
            authDomain: "orhida-gs6tht.firebaseapp.com",
            projectId: "orhida-gs6tht",
            storageBucket: "orhida-gs6tht.firebasestorage.app",
            messagingSenderId: "307153487951",
            appId: "1:307153487951:web:477b90a4350015b39c823a"));
  } else {
    await Firebase.initializeApp();
  }
}
