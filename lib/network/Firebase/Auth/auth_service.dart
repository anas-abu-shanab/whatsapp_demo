import 'dart:async';
import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<String?> signInWithPhone(String phoneNumber) async {
    final completer = Completer<String?>();
    log("phoneNumber : $phoneNumber");
    await _auth.verifyPhoneNumber(
      phoneNumber: phoneNumber,
      timeout: const Duration(seconds: 60),
      verificationCompleted: (PhoneAuthCredential credential) async {
        await _auth.signInWithCredential(credential);
        log("auth test : تم تسجيل الدخول بنجاح");
      },
      verificationFailed: (FirebaseAuthException e) {
        log("auth test : ${e.message ?? "حدث خطأ غير متوقع"}");
        // لو فشل التحقق نرجع null
        if (!completer.isCompleted) {
          completer.complete(null);
        }
      },
      codeSent: (String verificationId, int? resendToken) {
        log("verificationId : $verificationId");
        if (!completer.isCompleted) {
          completer.complete(verificationId); // نرجع الـ id هنا
        }
      },
      codeAutoRetrievalTimeout: (String verificationId) {
        if (!completer.isCompleted) {
          completer.complete(verificationId); // fallback لو انتهى الوقت
        }
      },
    );

    return completer.future;
  }


  Future<UserCredential?> verifyCode({required String verificationId, required String smsCode}) async {
    try {
      log("verificationId : $verificationId");
      log("smsCode : $smsCode");
      PhoneAuthCredential credential = PhoneAuthProvider.credential(
        verificationId: verificationId,
        smsCode: smsCode,
      );
      UserCredential userCredential = await _auth.signInWithCredential(credential);
      return userCredential;
    } catch (e) {
      log("verifyCode e : $e");
      return null;
    }
  }
}
