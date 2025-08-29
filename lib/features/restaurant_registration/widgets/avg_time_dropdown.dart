import 'package:cloud_kitchen_app/constants/app_colors.dart';
import 'package:flutter/material.dart';

class AvgTimeDropdownWidget extends StatelessWidget {
  final String label;
  final bool isRequired;
  final int? value;
  final void Function(int?) onChanged;
  const AvgTimeDropdownWidget({
    super.key,
    required this.label,
    required this.isRequired,
    this.value,
    required this.onChanged,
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
          Container(
            height: 46,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: Color(0xFFD0D5DD),
                width: 1,
              ),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                value: value,
                hint: Padding(
                  padding: const EdgeInsets.only(left: 1.6),
                  child: Text(
                    'Select time',
                    style: TextStyle(
                      color: Color(0xFF667085),
                      fontWeight: FontWeight.w400,
                      fontSize: 16,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
                borderRadius: BorderRadius.circular(10),
                dropdownColor: Colors.white,
                menuMaxHeight: 300,
                icon: const Icon(
                  Icons.arrow_drop_down_rounded,
                  color: Color(0xFFABABAB),
                ),
                items: [
                  for (var i = 5; i < 60; i += 1)
                    DropdownMenuItem(
                      value: i,
                      child: Text(
                        '$i minutes',
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.w400,
                          fontSize: 16,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                ],
                onChanged: onChanged,
              ),
            ),
          )
        ],
      ),
    );
  }
}
