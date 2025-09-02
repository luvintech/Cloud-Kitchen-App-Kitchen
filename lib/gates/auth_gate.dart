import 'package:cloud_kitchen_app/controllers/inventory_controller.dart';
import 'package:cloud_kitchen_app/controllers/order_controller.dart';
import 'package:cloud_kitchen_app/controllers/profile_controller.dart';
import 'package:cloud_kitchen_app/features/auth/view/login/login_screen.dart';
import 'package:cloud_kitchen_app/gates/owner_info_gate.dart';
import 'package:cloud_kitchen_app/widgets/screen_wrapper.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          print('Error in AuthGate: ${snapshot.error}');
          return LoginScreen();
        }

        if (snapshot.connectionState == ConnectionState.waiting) {
          return ScreenWrapper(
            child: Scaffold(
              backgroundColor: Colors.transparent,
            ),
          );
        }

        if (snapshot.hasData) {
          Provider.of<ProfileController>(context, listen: false).clearDatas();
          Provider.of<OrderController>(context, listen: false).clearDatas();
          Provider.of<InventoryController>(context, listen: false).clearDatas();
          Provider.of<ProfileController>(context, listen: false)
              .listenOwnerInfo();
          Provider.of<OrderController>(context, listen: false).listenOrders();
          Provider.of<InventoryController>(context, listen: false)
              .listenDishes();
          return OwnerInfoGate();
        } else {
          return LoginScreen();
        }
      },
    );
  }
}
