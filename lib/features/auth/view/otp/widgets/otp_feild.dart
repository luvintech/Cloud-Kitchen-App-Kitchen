import 'package:cloud_kitchen_app/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class OtpField extends StatelessWidget {
  final TextEditingController? controller;
  const OtpField({super.key, this.controller});

  @override
  Widget build(BuildContext context) {
    return PinCodeTextField(
      controller: controller,
      appContext: context,
      length: 6,
      autoFocus: true,
      showCursor: true,
      keyboardType: TextInputType.number,
      textStyle: TextStyle(color: AppColors.primaryBlue),
      pinTheme: PinTheme(
        shape: PinCodeFieldShape.box,
        borderRadius: BorderRadius.circular(4),
        borderWidth: 1,
        activeBorderWidth: 1,
        selectedBorderWidth: 1,
        inactiveBorderWidth: 1,
        disabledBorderWidth: 1,
        errorBorderWidth: 1,
        fieldHeight: 50,
        fieldWidth: 50,
        activeColor: AppColors.primaryBlue,
        selectedColor: AppColors.primaryBlue,
        inactiveColor: Colors.black,
        activeFillColor: Colors.transparent,
        selectedFillColor: Colors.transparent,
        inactiveFillColor: Colors.transparent,
      ),
      cursorColor: AppColors.primaryBlue,
      enableActiveFill: true,
    );
  }
}
