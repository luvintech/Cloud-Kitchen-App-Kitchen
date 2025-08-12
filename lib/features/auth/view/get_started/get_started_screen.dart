import 'dart:developer';
import 'dart:ui';
import 'package:cloud_kitchen_app/features/restaurant_registration/restaurant_registration_screen.dart';
import 'package:cloud_kitchen_app/widgets/textfeild.dart';
import 'package:cloud_kitchen_app/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../constants/app_colors.dart';

class GetstartedScreen extends StatefulWidget {
  const GetstartedScreen({super.key});

  @override
  State<GetstartedScreen> createState() => _GetstartedScreenState();
}

class _GetstartedScreenState extends State<GetstartedScreen> {
  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  // TextEditingController addressController = TextEditingController();
  // TextEditingController pinCodeController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _autoValidate = false;
  @override
  Widget build(BuildContext context) {
    return ScreenWrapper(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 70, bottom: 40),
                  child: SizedBox(
                      width: 183,
                      height: 80,
                      // alignment: Alignment.center,
                      child: SvgPicture.asset('assets/Icon.svg')),
                ),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 20.0, bottom: 10),
                    child: const Text(
                      'Get Started',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 30,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
                Form(
                  key: _formKey,
                  autovalidateMode: _autoValidate
                      ? AutovalidateMode.onUserInteraction
                      : AutovalidateMode.disabled,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomFeild(
                        label: "First name",
                        hint: "Enter first name",
                        controller: firstNameController,
                        isRequired: true,
                      ),
                      const SizedBox(height: 15),
                      CustomFeild(
                        label: "Last name",
                        hint: "Enter last name",
                        controller: lastNameController,
                        isRequired: true,
                      ),
                      const SizedBox(height: 15),
                      CustomFeild(
                        label: "Email",
                        hint: "Enter mail id",
                        controller: emailController,
                        isRequired: true,
                      ),

                      const SizedBox(height: 30),
                      _buildSubmitButton(context), // Pass the context here
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSubmitButton(BuildContext context) {
    // Accept context here
    return Container(
      width: double.infinity,
      height: 50,
      margin: const EdgeInsets.only(left: 17, right: 17, bottom: 30),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => RestaurantRegistrationScreen(),
              ),
            );
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: firstNameController.text.isNotEmpty
                ? AppColors.primaryBlue
                : const Color(0xFFE0E0E0),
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
              color: firstNameController.text.isNotEmpty
                  ? Colors.white
                  : Colors.black,
            ),
          ),
        ),
      ),
    );
  }
}
