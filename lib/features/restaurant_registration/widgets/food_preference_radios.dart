import 'package:cloud_kitchen_app/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:easy_radio/easy_radio.dart';

class FoodPreferenceRadios extends StatefulWidget {
  const FoodPreferenceRadios({super.key});

  @override
  State<FoodPreferenceRadios> createState() => _FoodPreferenceRadiosState();
}

class _FoodPreferenceRadiosState extends State<FoodPreferenceRadios> {
  String? foodPreference;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 17),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Food Preference*',
            style: TextStyle(
              fontSize: 14,
              color: AppColors.textGrey,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 7),
          Row(
            children: [
              EasyRadio(
                value: 'Veg',
                groupValue: foodPreference,
                onChanged: (value) {
                  setState(() {
                    foodPreference = value ?? 'Veg';
                  });
                },
                radius: 10,
                inactiveBorderColor: Color(0xFFD0D5DD),
                inactiveFillColor: Colors.white,
                activeBorderColor: AppColors.primaryBlue,
                dotColor: AppColors.primaryBlue,
              ),
              const SizedBox(width: 10),
              Text(
                "Veg",
                style: TextStyle(
                  fontSize: 16,
                  color: Color(0xFF667085),
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(width: 15),
              EasyRadio(
                value: "Nonveg",
                groupValue: foodPreference,
                onChanged: (value) {
                  setState(() {
                    foodPreference = value ?? 'Nonveg';
                  });
                },
                radius: 10,
                inactiveBorderColor: Color(0xFFD0D5DD),
                inactiveFillColor: Colors.white,
                activeBorderColor: AppColors.primaryBlue,
                dotColor: AppColors.primaryBlue,
              ),
              const SizedBox(width: 10),
              Text(
                "Non Veg",
                style: TextStyle(
                  fontSize: 16,
                  color: Color(0xFF667085),
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(width: 15),
              EasyRadio(
                value: "Both",
                groupValue: foodPreference,
                onChanged: (value) {
                  setState(() {
                    foodPreference = value ?? 'Both';
                  });
                },
                radius: 10,
                inactiveBorderColor: Color(0xFFD0D5DD),
                inactiveFillColor: Colors.white,
                activeBorderColor: AppColors.primaryBlue,
                dotColor: AppColors.primaryBlue,
              ),
              const SizedBox(width: 10),
              Text(
                "Both",
                style: TextStyle(
                  fontSize: 16,
                  color: Color(0xFF667085),
                  fontWeight: FontWeight.w400,
                ),
              )
            ],
          ),
        ],
      ),
    );
  }
}
