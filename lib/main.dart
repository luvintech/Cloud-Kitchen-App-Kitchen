import 'package:cloud_kitchen_app/controllers/auth_controller.dart';
import 'package:cloud_kitchen_app/controllers/inventory_controller.dart';
import 'package:cloud_kitchen_app/controllers/order_controller.dart';
import 'package:cloud_kitchen_app/controllers/owner_info_controller.dart';
import 'package:cloud_kitchen_app/controllers/profile_controller.dart';
import 'package:cloud_kitchen_app/controllers/restaurant_registration_controller.dart';
import 'package:cloud_kitchen_app/services/notification_service.dart';
import 'package:cloud_kitchen_app/services/push_notification_service.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_overlay_manager/flutter_overlay_manager.dart';

import 'features/auth/view/splash/splash_screen.dart';
import 'theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  await PushNotificationService().init();
  NotificationService().initialiseNotifications();

  final prefs = await SharedPreferences.getInstance();
  final bool isFirstTime = prefs.getBool('onboarding_done') ?? false;
  runApp(MyApp(showOnboarding: !isFirstTime));
}

class MyApp extends StatelessWidget {
  final bool showOnboarding;
  const MyApp({super.key, required this.showOnboarding});
  @override
  Widget build(BuildContext context) {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (context) => AuthController(),
        ),
        ChangeNotifierProvider(
          create: (context) => OwnerInfoController(),
        ),
        ChangeNotifierProvider(
          create: (context) => RestaurantRegistrationController(),
        ),
        ChangeNotifierProvider(
          create: (context) => InventoryController(),
        ),
        ChangeNotifierProvider(
          create: (context) => ProfileController(),
        ),
        ChangeNotifierProvider(
          create: (context) => OrderController(),
        ),
      ],
      child: MaterialApp(
        title: 'Cloud Kitchen',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        builder: (context, child) {
          return FlutterOverlayManager.I.builder((context) => child!);
        },
        home: SplashScreen(showOnboarding: showOnboarding),
      ),
    );
  }
}
