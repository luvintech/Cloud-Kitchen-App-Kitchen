import 'package:cloud_kitchen_app/features/auth/view/otp/otp_screen.dart';
import 'package:cloud_kitchen_app/features/loader_overlay/loader_overlay.dart';
import 'package:cloud_kitchen_app/gates/auth_gate.dart';
import 'package:cloud_kitchen_app/services/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class AuthController extends ChangeNotifier {
  final TextEditingController phoneController = TextEditingController();

  bool isTermsAccepted = false;

  void toggleTermsAccepted(bool? value) {
    isTermsAccepted = value ?? false;
    notifyListeners();
  }

  final List<TextEditingController> otpControllers = List.generate(
    6,
    (index) => TextEditingController(),
  );

  @override
  void dispose() {
    phoneController.dispose();
    for (var controller in otpControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  void sendOtp(BuildContext context) async {
    LoaderOverlay.show();
    try {
      final result =
          await AuthService().sendOTP(context, "+91${phoneController.text}");
      LoaderOverlay.hide();
      if (result) {
        Fluttertoast.showToast(
          msg: "OTP sent successfully",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          timeInSecForIosWeb: 1,
          fontSize: 16.0,
        );
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => OtpScreen(),
          ),
        );
      } else {
        Fluttertoast.showToast(
          msg: "Failed to send OTP",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          timeInSecForIosWeb: 1,
          backgroundColor: Colors.red,
          fontSize: 16.0,
        );
      }
    } catch (e) {
      LoaderOverlay.hide();
      Fluttertoast.showToast(
        msg: "Error sending OTP: ${e.toString()}",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 1,
        backgroundColor: Colors.red,
        fontSize: 16.0,
      );
    }
  }

  Future<bool> resendOtp(BuildContext context) async {
    LoaderOverlay.show();
    try {
      final result =
          await AuthService().sendOTP(context, "+91${phoneController.text}");
      LoaderOverlay.hide();
      if (result) {
        Fluttertoast.showToast(
          msg: "OTP resent successfully",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          timeInSecForIosWeb: 1,
          fontSize: 16.0,
        );
        return true;
      } else {
        Fluttertoast.showToast(
          msg: "Failed to resend OTP",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          timeInSecForIosWeb: 1,
          backgroundColor: Colors.red,
          fontSize: 16.0,
        );
        return false;
      }
    } catch (e) {
      LoaderOverlay.hide();
      Fluttertoast.showToast(
        msg: "Error resending OTP: ${e.toString()}",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 1,
        backgroundColor: Colors.red,
        fontSize: 16.0,
      );
      return false;
    }
  }

  void verifyOtp(BuildContext context) async {
    String otp = otpControllers.map((controller) => controller.text).join();
    if (otp.length < 6) {
      Fluttertoast.showToast(
        msg: "Please enter a valid OTP",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 1,
        backgroundColor: Colors.red,
        fontSize: 16.0,
      );
      return;
    }

    LoaderOverlay.show();
    try {
      await AuthService().verifyOTP(context, otp);
      LoaderOverlay.hide();
      Fluttertoast.showToast(
        msg: "OTP verified successfully",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 1,
        fontSize: 16.0,
      );
      phoneController.clear();
      isTermsAccepted = false;
      for (var controller in otpControllers) {
        controller.clear();
      }
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
          builder: (context) => AuthGate(),
        ),
        (router) => false,
      );
    } catch (e) {
      LoaderOverlay.hide();
      Fluttertoast.showToast(
        msg: "Error verifying OTP: ${e.toString()}",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 1,
        backgroundColor: Colors.red,
        fontSize: 16.0,
      );
    }
  }
}
