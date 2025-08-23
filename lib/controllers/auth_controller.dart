import 'package:cloud_kitchen_app/features/auth/view/otp/otp_screen.dart';
import 'package:cloud_kitchen_app/features/loader_overlay/loader_overlay.dart';
import 'package:cloud_kitchen_app/gates/auth_gate.dart';
import 'package:cloud_kitchen_app/services/auth_service.dart';
import 'package:flutter/material.dart';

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

  void sendOtp(BuildContext context) {
    LoaderOverlay.show(context);
    try {
      AuthService()
          .sendOTP(context, "+91${phoneController.text}")
          .then((value) {
        LoaderOverlay.hide(context);
        if (value) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text("OTP sent successfully"),
            ),
          );
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => OtpScreen(),
            ),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text("Failed to send OTP"),
            ),
          );
        }
      });
    } catch (e) {
      LoaderOverlay.hide(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Error sending OTP"),
        ),
      );
    }
  }

  bool resendOtp(BuildContext context) {
    LoaderOverlay.show(context);
    try {
      AuthService()
          .sendOTP(context, "+91${phoneController.text}")
          .then((value) {
        LoaderOverlay.hide(context);
        if (value) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text("OTP resent successfully"),
            ),
          );
          return true;
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text("Failed to resend OTP"),
            ),
          );
          return false;
        }
      });
    } catch (e) {
      LoaderOverlay.hide(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Error resending OTP"),
        ),
      );
      return false;
    }
    return false;
  }

  void verifyOtp(BuildContext context) {
    String otp = otpControllers.map((controller) => controller.text).join();
    if (otp.length < 4) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Please enter a valid 4-digit OTP"),
        ),
      );
      return;
    }

    LoaderOverlay.show(context);
    try {
      AuthService().verifyOTP(context, otp).then((value) {
        LoaderOverlay.hide(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("OTP verified successfully"),
          ),
        );
        phoneController.clear();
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
      });
    } catch (e) {
      LoaderOverlay.hide(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Error verifying OTP"),
        ),
      );
    }
  }
}
