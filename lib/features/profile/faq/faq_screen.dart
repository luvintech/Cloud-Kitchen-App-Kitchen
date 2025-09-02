import 'package:cloud_kitchen_app/constants/app_colors.dart';
import 'package:flutter/material.dart';

class FAQScreen extends StatelessWidget {
  const FAQScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFBFAF9),
      appBar: AppBar(
        elevation: 4,
        shadowColor: Colors.black.withValues(alpha: 0.2),
        backgroundColor: const Color(0xFFFBFAF9),
        surfaceTintColor: const Color(0xFFFBFAF9),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Frequently Asked Questions",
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
                "Got Questions? We've Got Answers!",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primaryBlue,
                ),
              ),
              const SizedBox(height: 20),

              // FAQ Items
              _buildFAQItem(
                "How do I place an order?",
                "Simply browse our menu, select your favorite items, add them to cart, and proceed to checkout. You can pay online or choose cash on delivery.",
              ),

              _buildFAQItem(
                "What are your delivery hours?",
                "We deliver from 11:00 AM to 11:00 PM, 7 days a week. Orders placed after 10:30 PM will be delivered the next day.",
              ),

              _buildFAQItem(
                "How long does delivery take?",
                "Standard delivery takes 30-45 minutes. During peak hours, it may take up to 60 minutes. We'll keep you updated with real-time tracking.",
              ),

              _buildFAQItem(
                "Do you have minimum order requirements?",
                "Yes, we have a minimum order value of ₹150 for delivery. This helps us maintain quality service and reasonable delivery costs.",
              ),

              _buildFAQItem(
                "What payment methods do you accept?",
                "We accept all major debit/credit cards, UPI payments, net banking, digital wallets, and cash on delivery.",
              ),

              _buildFAQItem(
                "Can I modify my order after placing it?",
                "Orders can be modified within 5 minutes of placing them. After that, our kitchen starts preparing your food and changes aren't possible.",
              ),

              _buildFAQItem(
                "What if my food arrives cold or damaged?",
                "We strive for quality, but if you're not satisfied, please contact us immediately. We'll either replace your order or provide a full refund.",
              ),

              _buildFAQItem(
                "Do you cater to dietary restrictions?",
                "Yes! We have various options for vegetarian, vegan, gluten-free, and other dietary preferences. Check our menu filters.",
              ),

              _buildFAQItem(
                "How do I track my order?",
                "Once your order is confirmed, you'll receive real-time updates via SMS and in-app notifications. You can also track your delivery partner's location.",
              ),

              _buildFAQItem(
                "What if I'm not home during delivery?",
                "Please ensure someone is available to receive the order. If unavailable, contact our delivery partner. Repeated failed deliveries may result in order cancellation.",
              ),

              _buildFAQItem(
                "How do I report an issue with my order?",
                "Go to 'My Orders' → Select the specific order → 'Report Issue', or contact our customer support directly through the app.",
              ),

              _buildFAQItem(
                "Are there any delivery charges?",
                "Delivery charges vary based on distance and order value. Orders above ₹300 get free delivery within 5km radius.",
              ),

              const SizedBox(height: 30),

              const Text(
                "Still have questions?",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primaryBlue,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                "Feel free to reach out to our customer support team through the 'Contact Us' section. We're here to help!",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.black87,
                  height: 1.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFAQItem(String question, String answer) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ExpansionTile(
        tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        iconColor: AppColors.primaryBlue,
        collapsedIconColor: Colors.grey[600],
        shape: Border.all(color: Colors.transparent),
        title: Text(
          question,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        children: [
          Text(
            answer,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.black54,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}
