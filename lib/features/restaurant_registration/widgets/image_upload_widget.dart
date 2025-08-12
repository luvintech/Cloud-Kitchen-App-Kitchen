import 'package:cloud_kitchen_app/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:dotted_border/dotted_border.dart';

Widget imageUploadWidget() {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 17),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Upload Restaurant Photo*',
          style: TextStyle(
            fontSize: 14,
            color: AppColors.textGrey,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 7),
        DottedBorder(
          color: Color(0xFFD0D5DD),
          strokeWidth: 1,
          dashPattern: [7, 6],
          borderType: BorderType.RRect,
          radius: const Radius.circular(4),
          child: Container(
            height: 70,
            width: 70,
            color: Colors.transparent,
            child: Icon(
              Icons.add,
              color: AppColors.textGrey,
            ),
          ),
        ),
      ],
    ),
  );
}
