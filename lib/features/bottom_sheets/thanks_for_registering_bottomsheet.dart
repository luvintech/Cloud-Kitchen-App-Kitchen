import 'dart:ui';

import 'package:flutter/material.dart';

class ThanksForRegisteringBottomsheet extends StatelessWidget {
  const ThanksForRegisteringBottomsheet({super.key});

  Future<void> show(BuildContext context) async {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Stack(
        children: [
          InkWell(
            onTap: () {
              Navigator.pop(context);
            },
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
              child: Container(),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: const ThanksForRegisteringBottomsheet(),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 30),
          Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Color(0xFFFEF3F2),
            ),
            padding: EdgeInsets.all(8),
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFFFEE4E2),
              ),
              padding: EdgeInsets.all(7),
              child: Icon(
                Icons.error_outline,
                color: Color(0xFFD92D20),
                size: 28,
              ),
            ),
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 17),
            child: FittedBox(
              child: Text(
                "Thanks for Registering Your Restaurant!",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              "We appreciate you joining us! Your restaurant registration is currently under review. Once our admin approves it, you’ll be able to add your products and start serving customers.",
              style: TextStyle(
                fontSize: MediaQuery.of(context).size.width < 340 ? 14 : 16,
                fontWeight: FontWeight.w400,
                color: Color(0xFF535862),
              ),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 25),
        ],
      ),
    );
  }
}
