import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:mehngai_tracker/app/routes/app_routes.dart';

class LoginViewModel extends GetxController {
  final TextEditingController phoneController = TextEditingController();
  final RxnString phoneError = RxnString();
  final RxBool isLoading = false.obs;

  final FirebaseAuth _auth = FirebaseAuth.instance;

  @override
  void onClose() {
    phoneController.dispose();
    super.onClose();
  }

  String get _digits => phoneController.text.replaceAll(RegExp(r'\D'), '');

  void onPhoneChanged(String _) => phoneError.value = null;

  // ---------------- Phone OTP ----------------

  Future<void> sendOtp() async {
    final d = _digits;
    if (d.length != 10 || !d.startsWith('3')) {
      phoneError.value = 'Sahi number likhein, jaise 300 1234567';
      return;
    }
    phoneError.value = null;
    FocusManager.instance.primaryFocus?.unfocus();

    isLoading.value = true;
    try {
      final confirmation = await _auth.signInWithPhoneNumber('+92$d');
      isLoading.value = false;

      final code = await _askText(
        title: 'OTP likhein',
        hint: '6 digit code',
        keyboard: TextInputType.number,
      );
      if (code == null || code.isEmpty) return;

      isLoading.value = true;
      final cred = await confirmation.confirm(code);
      await _saveUser(cred.user, provider: 'phone');
      _goNext();
    } on FirebaseAuthException catch (e) {
      _showError(_message(e));
    } catch (e) {
      _showError('Kuch masla aa gaya: $e');
    } finally {
      isLoading.value = false;
    }
  }

  // ---------------- Email ----------------

  Future<void> continueWithEmail() async {
    final email = await _askText(
      title: 'Email likhein',
      hint: 'aap@gmail.com',
      keyboard: TextInputType.emailAddress,
    );
    if (email == null || email.isEmpty) return;

    final password = await _askText(
      title: 'Password likhein',
      hint: 'kam az kam 6 characters',
      obscure: true,
    );
    if (password == null || password.isEmpty) return;

    isLoading.value = true;
    try {
      UserCredential cred;
      try {
        cred = await _auth.createUserWithEmailAndPassword(
            email: email, password: password);
      } on FirebaseAuthException catch (e) {
        if (e.code == 'email-already-in-use') {
          cred = await _auth.signInWithEmailAndPassword(
              email: email, password: password);
        } else {
          rethrow;
        }
      }
      await _saveUser(cred.user, provider: 'email');
      _goNext();
    } on FirebaseAuthException catch (e) {
      _showError(_message(e));
    } catch (e) {
      _showError('Kuch masla aa gaya: $e');
    } finally {
      isLoading.value = false;
    }
  }

  // ---------------- Google ----------------

  Future<void> continueWithGoogle() async {
    isLoading.value = true;
    try {
      final UserCredential cred;
      if (GetPlatform.isWeb) {
        cred = await _auth.signInWithPopup(GoogleAuthProvider());
      } else {
        cred = await _auth.signInWithProvider(GoogleAuthProvider());
      }
      await _saveUser(cred.user, provider: 'google');
      _goNext();
    } on FirebaseAuthException catch (e) {
      if (e.code != 'popup-closed-by-user' &&
          e.code != 'cancelled-popup-request') {
        _showError(_message(e));
      }
    } catch (e) {
      _showError('Kuch masla aa gaya: $e');
    } finally {
      isLoading.value = false;
    }
  }

  void continueAsGuest() => _goNext();

  // ---------------- Helpers ----------------

  Future<void> _saveUser(User? user, {required String provider}) async {
    if (user == null) return;
    await FirebaseFirestore.instance.collection('users').doc(user.uid).set({
      'uid': user.uid,
      'phone': user.phoneNumber,
      'email': user.email,
      'name': user.displayName,
      'provider': provider,
      'lastLoginAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  Future<String?> _askText({
    required String title,
    required String hint,
    TextInputType keyboard = TextInputType.text,
    bool obscure = false,
  }) async {
    final c = TextEditingController();
    final result = await Get.dialog<String>(
      AlertDialog(
        title: Text(title),
        content: TextField(
          controller: c,
          autofocus: true,
          keyboardType: keyboard,
          obscureText: obscure,
          decoration: InputDecoration(hintText: hint),
          onSubmitted: (v) => Get.back(result: v.trim()),
        ),
        actions: [
          TextButton(onPressed: () => Get.back(), child: const Text('Cancel')),
          TextButton(
            onPressed: () => Get.back(result: c.text.trim()),
            child: const Text('Aage'),
          ),
        ],
      ),
      barrierDismissible: false,
    );
    return result;
  }

  String _message(FirebaseAuthException e) {
    switch (e.code) {
      case 'invalid-verification-code':
        return 'OTP ghalat hai.';
      case 'invalid-phone-number':
        return 'Phone number sahi nahi hai.';
      case 'too-many-requests':
        return 'Bohat zyada koshishein. Thori der baad try karein.';
      case 'weak-password':
        return 'Password kam az kam 6 characters ka rakhein.';
      case 'invalid-email':
        return 'Email sahi nahi hai.';
      case 'wrong-password':
      case 'invalid-credential':
        return 'Email ya password ghalat hai.';
      case 'operation-not-allowed':
        return 'Ye login method Firebase Console mein enable nahi hai.';
      default:
        return e.message ?? 'Login nahi ho saka (${e.code}).';
    }
  }

  void _showError(String msg) {
    Get.snackbar(
      'Login nahi hua',
      msg,
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(16),
    );
  }

  void _goNext() => Get.toNamed(Routes.area);
}