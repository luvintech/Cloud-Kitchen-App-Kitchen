import 'dart:async';

import 'package:cloud_kitchen_app/gates/auth_gate.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class AuthService {
  static final AuthService _instance = AuthService._internal();

  factory AuthService() {
    return _instance;
  }

  AuthService._internal();

  final FirebaseAuth _auth = FirebaseAuth.instance;

  String _verificationId = '';

  User getcurrentuser() {
    return _auth.currentUser!;
  }

  Future<bool> sendOTP(BuildContext context, String phoneNumber) async {
    final completer = Completer<bool>();
    await _auth.verifyPhoneNumber(
      phoneNumber: phoneNumber,
      timeout: Duration(seconds: 60),
      verificationCompleted: (PhoneAuthCredential credential) async {
        await _auth.signInWithCredential(credential);
      },
      verificationFailed: (FirebaseAuthException e) {
        completer.complete(false);
      },
      codeSent: (String verificationId, int? resendToken) async {
        _verificationId = verificationId;

        completer.complete(true);
      },
      codeAutoRetrievalTimeout: (String verificationId) {
        _verificationId = verificationId;
      },
    );
    return completer.future;
  }

  Future verifyOTP(BuildContext context, String smsCode) async {
    PhoneAuthCredential credential = PhoneAuthProvider.credential(
      verificationId: _verificationId,
      smsCode: smsCode,
    );

    try {
      await _auth.signInWithCredential(credential);
    } catch (e) {}
  }

  Future<void> signOut() async {
    return await _auth.signOut();
  }

  Future deleteAccount(BuildContext context) async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      await user?.delete();
      await _auth.signOut();
    } on FirebaseAuthException catch (e) {
      if (e.code == 'requires-recent-login') {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Need to reauthenticate before deleting."),
          ),
        );

        _auth.signOut();
      }
    }
  }
}
