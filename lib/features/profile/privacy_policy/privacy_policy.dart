import 'package:cloud_kitchen_app/constants/app_colors.dart';
import 'package:flutter/material.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFBFAF9),
      appBar: AppBar(
        elevation: 4,
        shadowColor: Colors.black.withOpacity(0.2),
        backgroundColor: const Color(0xFFFBFAF9),
        surfaceTintColor: const Color(0xFFFBFAF9),
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios,
            color: Colors.black,
            size: 20,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Privacy Policy",
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w500,
            color: Colors.black,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                "Your Privacy Matters",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primaryBlue,
                ),
              ),
              SizedBox(height: 15),
              Text(
                "We value your privacy and are committed to protecting your personal information. "
                "This Privacy Policy explains how Cloud Kitchen collects, uses, and safeguards "
                "your data when you use our app.\n\n"
                "🔹 We collect minimal information (name, mobile number, email) required for providing our services.\n"
                "🔹 Your data is used only for order processing, delivery, and improving user experience.\n"
                "🔹 We never sell or share your personal data with third parties without consent.\n"
                "🔹 Transactions are secured using industry-standard encryption.\n\n"
                "By using our services, you agree to the practices outlined in this policy.",
                style:
                    TextStyle(fontSize: 16, color: Colors.black87, height: 1.5),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
