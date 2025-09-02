import 'package:flutter/material.dart';
import 'package:cloud_kitchen_app/constants/app_colors.dart';

class AboutUsScreen extends StatefulWidget {
  const AboutUsScreen({super.key});

  @override
  State<AboutUsScreen> createState() => _AboutUsScreenState();
}

class _AboutUsScreenState extends State<AboutUsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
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
          onPressed: () {
            if (mounted) {
              Navigator.pop(context);
            }
          },
        ),
        title: const Text(
          "About Us",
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
            children: [
              const Text(
                "Welcome to Cloud Kitchen!",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primaryBlue,
                ),
              ),
              const SizedBox(height: 15),
              const Text(
                "We are a next-generation food delivery platform bringing delicious meals "
                "directly from our kitchen to your doorstep. Our mission is to deliver "
                "fresh, hygienic, and affordable meals prepared with love.\n\n"
                "Why choose us?\n"
                "✅ Freshly prepared meals\n"
                "✅ Affordable pricing\n"
                "✅ Fast delivery\n"
                "✅ Hygienic & safe cooking standards\n\n"
                "Thank you for trusting Cloud Kitchen for your meals. We promise to keep serving you better every day!",
                style:
                    TextStyle(fontSize: 16, color: Colors.black87, height: 1.5),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
