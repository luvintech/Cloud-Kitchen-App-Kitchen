import 'package:cloud_kitchen_app/constants/app_colors.dart';
import 'package:cloud_kitchen_app/controllers/auth_controller.dart';
import 'package:cloud_kitchen_app/features/auth/view/otp/widgets/otp_feild.dart';
import 'package:cloud_kitchen_app/widgets/screen_wrapper.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'dart:async';

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  int _timerSeconds = 30;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    Provider.of<AuthController>(context, listen: false).otpController =
        TextEditingController();
    try {
      _startTimer();
    } catch (e) {
      print('Error in initState: $e');
    }
  }

  String get formattedTime => _timerSeconds.toString().padLeft(2, '0');
  void _startTimer() {
    try {
      _timer?.cancel();
      if (mounted) {
        setState(() {
          _timerSeconds = 30;
        });
      }

      _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
        if (_timerSeconds > 0) {
          if (mounted) {
            setState(() {
              _timerSeconds--;
            });
          }
        } else {
          timer.cancel();
          _timer = null;
        }
      });
    } catch (e) {
      print('Error starting timer: $e');
    }
  }

  void _resendOtp() async {
    try {
      final bool sent =
          await Provider.of<AuthController>(context, listen: false)
              .resendOtp(context);
      if (sent) {
        _startTimer();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error resending OTP: ${e.toString()}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  void dispose() {
    _timer?.cancel();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthController>(
      builder: (context, value, child) => ScreenWrapper(
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 27.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 70),
                  Container(
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                      color: AppColors.primaryBlue.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Icon(
                          Icons.rectangle_rounded,
                          size: 45,
                          color: AppColors.primaryBlue,
                        ),
                        Icon(
                          Icons.onetwothree,
                          size: 36,
                          color: const Color.fromARGB(255, 205, 239, 255)
                              .withOpacity(0.9),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 26),
                  const Text(
                    'OTP \u{1F511}',
                    style: TextStyle(
                      fontSize: 33,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 15),
                  const Text(
                    "You would've received an OTP on your device right now",
                    style: TextStyle(
                        fontSize: 14,
                        color: Color(0xFF141313),
                        fontWeight: FontWeight.w400),
                  ),
                  const SizedBox(height: 30),
                  OtpField(controller: value.otpController),
                  const SizedBox(height: 17),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 2.0),
                        child: Text(
                          _timerSeconds != 0
                              ? "${"0:$formattedTime"} Sec"
                              : "0:00 Sec",
                          style: TextStyle(
                              fontSize: 14,
                              color: Colors.black,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                      SizedBox(
                        width: 30,
                      ),
                      GestureDetector(
                        onTap: _timerSeconds == 0 ? _resendOtp : null,
                        child: Text(
                          "Resend OTP",
                          style: TextStyle(
                            fontSize: 15,
                            color: _timerSeconds != 0
                                ? AppColors.grayText
                                : AppColors.primaryBlue,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
          bottomNavigationBar: Container(
            padding: const EdgeInsets.symmetric(horizontal: 27.0),
            width: double.infinity,
            height: 50,
            margin: const EdgeInsets.only(bottom: 30),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              child: ElevatedButton(
                onPressed: () {
                  if (value.otpController.text.trim().length == 6) {
                    try {
                      final authController =
                          Provider.of<AuthController>(context, listen: false);
                      authController.verifyOtp(context);
                    } catch (e) {
                      // Handle any errors that might occur
                      if (mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content:
                                Text('Error verifying OTP: ${e.toString()}'),
                            backgroundColor: Colors.red,
                            duration: Duration(seconds: 3),
                          ),
                        );
                      }
                      print('Error in OTP verification: $e');
                    }
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: value.otpController.text.trim().length == 6
                      ? AppColors.primaryBlue
                      : const Color(0xFFE0DEE1),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 0,
                ),
                child: Text(
                  'Next',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: value.otpController.text.trim().length == 6
                        ? Colors.white
                        : Colors.black,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
