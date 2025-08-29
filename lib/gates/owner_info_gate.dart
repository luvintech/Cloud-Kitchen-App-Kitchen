import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_kitchen_app/features/auth/view/get_started/get_started_screen.dart';
import 'package:cloud_kitchen_app/gates/new_restaurant_gate.dart';
import 'package:cloud_kitchen_app/services/auth_service.dart';
import 'package:cloud_kitchen_app/widgets/screen_wrapper.dart';
import 'package:flutter/material.dart';

class OwnerInfoGate extends StatelessWidget {
  const OwnerInfoGate({super.key});

  @override
  Widget build(BuildContext context) {
    final user = AuthService().getcurrentuser();

    if (user == null) {
      return GetstartedScreen();
    }

    return StreamBuilder<DocumentSnapshot>(
      stream: FirebaseFirestore.instance
          .collection("owners")
          .doc(user.uid)
          .snapshots(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          print('Error in OwnerInfoGate: ${snapshot.error}');
          return GetstartedScreen();
        }

        if (snapshot.connectionState == ConnectionState.waiting) {
          return ScreenWrapper(
            child: Scaffold(
              backgroundColor: Colors.transparent,
            ),
          );
        }

        if (snapshot.hasData && snapshot.data!.exists) {
          return NewRestaurantGate();
        } else {
          return GetstartedScreen();
        }
      },
    );
  }
}
