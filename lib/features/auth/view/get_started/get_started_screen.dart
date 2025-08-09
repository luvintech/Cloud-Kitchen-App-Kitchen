import 'dart:developer';
import 'dart:ui';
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
                  child: Container(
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
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Form(
                    key: _formKey,
                    autovalidateMode: _autoValidate
                        ? AutovalidateMode.onUserInteraction
                        : AutovalidateMode.disabled,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildTextField('First name', firstNameController,
                            isRequired: true),
                        const SizedBox(height: 10),
                        _buildTextField('Last name', lastNameController,
                            isRequired: false),
                        const SizedBox(height: 10),
                        _buildTextField('Email', emailController,
                            isRequired: false),

                        const SizedBox(height: 30),
                        _buildSubmitButton(context), // Pass the context here
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(String label, TextEditingController control,
      {bool isNumeric = false, bool isRequired = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          isRequired ? ' $label*' : ' $label',
          style: TextStyle(
              fontSize: 16,
              color: AppColors.textGrey,
              fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 5),
        TextFormField(
          controller: control,
          keyboardType: isNumeric ? TextInputType.number : TextInputType.text,
          cursorColor: Colors.black,
          validator: (value) {
            if (isRequired && (value == null || value.isEmpty)) {
              return '$label is Required';
            }
            return null;
          },
          onChanged: (val) {
            setState(() {
              control.text = val;

              if (!_autoValidate) {
                setState(() {
                  _autoValidate = true;
                });
              }
              _formKey.currentState?.validate();
            });
          },
          decoration: InputDecoration(
            hintText: label == 'Email'
                ? 'Enter mail id'
                : 'Enter ${label.toLowerCase()}',
            hintStyle: const TextStyle(
                color: Color(0xFF667085), fontWeight: FontWeight.w400),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.0),
              borderSide:
                  const BorderSide(color: Color(0xFFD0D5DD), width: 1.0),
            ),
            errorBorder: OutlineInputBorder(
              borderSide:
                  const BorderSide(color: Color(0xFFD0D5DD), width: 1.0),
              borderRadius: BorderRadius.circular(8.0),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderSide:
                  const BorderSide(color: Color(0xFFD0D5DD), width: 1.0),
              borderRadius: BorderRadius.circular(8.0),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.0),
              borderSide:
                  const BorderSide(color: Color(0xFFD0D5DD), width: 1.0),
            ),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
            fillColor: Colors.white,
            filled: true,
          ),
        ),
      ],
    );
  }

  Widget _buildSubmitButton(BuildContext context) {
    // Accept context here
    return Container(
      width: double.infinity,
      height: 50,
      margin: const EdgeInsets.only(bottom: 30),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        child: ElevatedButton(
          onPressed: () {},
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
