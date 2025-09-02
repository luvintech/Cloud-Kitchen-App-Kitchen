import 'package:cloud_kitchen_app/constants/app_colors.dart';
import 'package:flutter/material.dart';

class CancellationPolicyScreen extends StatelessWidget {
  const CancellationPolicyScreen({super.key});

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
          "Cancellation Policy",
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
                "Our Cancellation Rules",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primaryBlue,
                ),
              ),
              SizedBox(height: 15),
              Text(
                "At Cloud Kitchen, we work hard to prepare your meals fresh and on time. "
                "We also understand that sometimes plans change. Our cancellation policy is as follows:\n\n"
                "🔹 Orders can be cancelled within 5 minutes of placing them for a full refund.\n"
                "🔹 After food preparation has started, cancellations are not permitted.\n"
                "🔹 If the order is cancelled due to restaurant or delivery partner issues, a full refund will be issued.\n"
                "🔹 Refunds will be processed to your original payment method within 5–7 business days.\n\n"
                "We appreciate your understanding as we strive to serve you better!",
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
