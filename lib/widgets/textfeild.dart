import 'package:cloud_kitchen_app/constants/app_colors.dart';
import 'package:flutter/material.dart';

class CustomFeild extends StatelessWidget {
  final TextEditingController? controller;
  final String label;
  final String? hint;
  final bool? isRequired;
  final bool? isNumeric;
  final bool readOnly;
  final void Function(String)? onChanged;
  final void Function()? onTap;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final int? maxLines;
  final int? maxLength;
  final Color? hintColor;

  const CustomFeild({
    super.key,
    this.isRequired,
    required this.label,
    this.controller,
    this.isNumeric,
    this.readOnly = false,
    this.hint,
    this.onChanged,
    this.suffixIcon,
    this.onTap,
    this.maxLines = 1,
    this.maxLength,
    this.prefixIcon,
    this.hintColor,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 17),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            isRequired == true ? '$label*' : label,
            style: TextStyle(
              fontSize: 14,
              color: AppColors.textGrey,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 7),
          TextFormField(
            key: key,
            controller: controller,
            readOnly: readOnly,
            maxLines: maxLines,
            keyboardType:
                isNumeric == true ? TextInputType.number : TextInputType.text,
            cursorColor: Colors.black,
            validator: (value) {
              if (isRequired == true && (value == null || value.isEmpty)) {
                return '$label is Required';
              }
              return null;
            },
            onChanged: onChanged,
            onTap: onTap,
            maxLength: maxLength,
            buildCounter: (BuildContext context,
                    {required int currentLength,
                    required bool isFocused,
                    required int? maxLength}) =>
                null,
            decoration: InputDecoration(
              prefixIcon: prefixIcon,
              suffixIcon: suffixIcon,
              hintText: hint,
              hintStyle: TextStyle(
                  color: hintColor ?? Color(0xFF667085),
                  fontWeight: FontWeight.w400),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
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
      ),
    );
  }
}
