import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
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

  User? getcurrentuser() {
    return _auth.currentUser;
  }

  Future<bool> sendOTP(BuildContext context, String phoneNumber) async {
    final completer = Completer<bool>();
    try {
      await _auth.verifyPhoneNumber(
        phoneNumber: phoneNumber,
        timeout: Duration(seconds: 60),
        verificationCompleted: (PhoneAuthCredential credential) async {
          try {
            await _auth.signInWithCredential(credential);
            if (!completer.isCompleted) completer.complete(true);
          } catch (e) {
            if (!completer.isCompleted) completer.complete(false);
          }
        },
        verificationFailed: (FirebaseAuthException e) {
          if (!completer.isCompleted) completer.complete(false);
          print('Verification failed: ${e.message}');
        },
        codeSent: (String verificationId, int? resendToken) async {
          _verificationId = verificationId;
          if (!completer.isCompleted) completer.complete(true);
        },
        codeAutoRetrievalTimeout: (String verificationId) {
          _verificationId = verificationId;
        },
      );
    } catch (e) {
      if (!completer.isCompleted) completer.complete(false);
    }
    return completer.future;
  }

  Future<bool> verifyOTP(BuildContext context, String smsCode) async {
    if (_verificationId.isEmpty) {
      throw Exception('Verification ID is empty. Please request OTP first.');
    }

    PhoneAuthCredential credential = PhoneAuthProvider.credential(
      verificationId: _verificationId,
      smsCode: smsCode,
    );

    try {
      await _auth.signInWithCredential(credential);
      return true;
    } catch (e) {
      throw Exception('Failed to verify OTP: ${e.toString()}');
    }
  }

  Future<void> signOut(BuildContext context) async {
    await _auth.signOut();

    Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(
          builder: (context) => AuthGate(),
        ),
        (route) => false);
  }

  Future deleteAccount(BuildContext context) async {
    try {
      final user = FirebaseAuth.instance.currentUser;

      await FirebaseFirestore.instance
          .collection("owners")
          .doc(user?.uid)
          .delete();

      await FirebaseFirestore.instance
          .collection("restaurants")
          .doc(user?.uid)
          .delete();

      await user?.delete();

      await _auth.signOut();
    } on FirebaseAuthException catch (e) {
      if (e.code == 'requires-recent-login') {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            backgroundColor: Colors.red,
            content: Text("Need to reauthenticate before deleting."),
          ),
        );
        await _auth.signOut();
      }
    }
  }
}
