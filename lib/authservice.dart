import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

class AuthService {
  final auth = FirebaseAuth.instance;

  Future<User?> createUserWithEmailAndPassword(String email, String password) async {
    try {
      final cred = await auth.createUserWithEmailAndPassword(email: email, password: password);
      return cred.user;
    } catch (e) {
      print(e);
      return null;
    }
  }

  Future<User?> loginUserWithEmailAndPassword(String email, String password) async {
    try {
      final cred = await auth.signInWithEmailAndPassword(email: email, password: password);
      return cred.user;
    } catch (e) {
      print(e);
      return null;
    }
  }

  Future<UserCredential?> loginWithGoogle() async {
    try {
      if (kIsWeb) {
        // ✅ 웹: Firebase 팝업/리디렉션
        final provider = GoogleAuthProvider();
        // 필요한 경우 scope/커스텀 파라미터 추가
        // provider.addScope('https://www.googleapis.com/auth/contacts.readonly');
        // provider.setCustomParameters({'prompt': 'select_account'});

        return await auth.signInWithPopup(provider); // 또는 signInWithRedirect(provider)
      } else {
        // ✅ 모바일: google_sign_in 7.x
        await GoogleSignIn.instance.initialize();
        final user = await GoogleSignIn.instance.authenticate();
        final tokens = await user.authentication; // idToken 제공
        final cred = GoogleAuthProvider.credential(idToken: tokens.idToken);
        return await auth.signInWithCredential(cred);
      }
    } catch (e) {
      print('Google sign-in error: $e');
      return null;
    }
  }

  Future<void> signOut() async {
    try {
      // (선택) GoogleSignIn이 initialize된 상태인지 보장
      await GoogleSignIn.instance.initialize();

      // 구글 세션 먼저 끊기
      await GoogleSignIn.instance.signOut();

      // Firebase 세션 끊기
      await auth.signOut();

      print('Signed out successfully');
    } catch (e) {
      print('Sign-out error: $e');
    }
  }
}
