import 'package:cloud_kitchen_app/features/loader_overlay/loader_overlay.dart';
import 'package:cloud_kitchen_app/models/owner_info_model.dart';
import 'package:cloud_kitchen_app/services/auth_service.dart';
import 'package:cloud_kitchen_app/services/owner_info_service.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class OwnerInfoController extends ChangeNotifier {
  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();
  TextEditingController emailController = TextEditingController();

  OwnerInfoController() {
    firstNameController.addListener(() => notifyListeners());
  }

  void setFirstName(String value) {
    firstNameController.text = value;
    notifyListeners();
  }

  Future<void> saveOwnerInfo() async {
    LoaderOverlay.show();
    final token = await FirebaseMessaging.instance.getToken();
    OwnerInfoModel ownerInfo = OwnerInfoModel(
      firstName: firstNameController.text.trim(),
      lastName: lastNameController.text.isNotEmpty
          ? lastNameController.text.trim()
          : null,
      email:
          emailController.text.isNotEmpty ? emailController.text.trim() : null,
      mobileNumber: AuthService().getcurrentuser()!.phoneNumber!,
      fcmToken: token ?? '',
      createdOn: DateTime.now(),
      updatedOn: DateTime.now(),
    );

    try {
      final bool isSaved = await OwnerInfoService().saveOwnerInfo(ownerInfo);

      LoaderOverlay.hide();

      if (isSaved) {
        clearControllers();

        Fluttertoast.showToast(
          msg: "Information saved successfully",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          timeInSecForIosWeb: 1,
          textColor: Colors.white,
          fontSize: 16.0,
        );
      } else {
        Fluttertoast.showToast(
          msg: "Failed to save information. Please try again.",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          timeInSecForIosWeb: 1,
          backgroundColor: Colors.red,
          fontSize: 16.0,
        );
      }
    } catch (e, stackTrace) {
      debugPrint('Error saving owner info: $e\nStack trace: $stackTrace');

      LoaderOverlay.hide();
    }
  }

  void clearControllers() {
    firstNameController.clear();
    lastNameController.clear();
    emailController.clear();
    notifyListeners();
  }
}
