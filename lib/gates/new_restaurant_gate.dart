import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_kitchen_app/features/bottom_nav.dart';
import 'package:cloud_kitchen_app/features/restaurant_registration/restaurant_registration_screen.dart';
import 'package:cloud_kitchen_app/features/waiting_for_approval/waiting_for_approval_screen.dart';
import 'package:cloud_kitchen_app/services/auth_service.dart';
import 'package:cloud_kitchen_app/widgets/screen_wrapper.dart';
import 'package:flutter/material.dart';

class NewRestaurantGate extends StatelessWidget {
  const NewRestaurantGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<DocumentSnapshot>(
      stream: FirebaseFirestore.instance
          .collection("restaurants")
          .doc(AuthService().getcurrentuser()!.uid)
          .snapshots(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          print('Error in NewRestaurantGate: ${snapshot.error}');
          return RestaurantRegistrationScreen();
        }

        if (snapshot.connectionState == ConnectionState.waiting) {
          return ScreenWrapper(
            child: Scaffold(
              backgroundColor: Colors.transparent,
            ),
          );
        }
        if (snapshot.hasData && snapshot.data!.exists) {
          if (snapshot.data!['isApproved'] == true) {
            return BottomNav();
          }
          return WaitingForApprovalScreen();
        } else {
          return RestaurantRegistrationScreen();
        }
      },
    );
  }
}
