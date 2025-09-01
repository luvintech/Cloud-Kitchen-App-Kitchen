import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_kitchen_app/features/loader_overlay/loader_overlay.dart';
import 'package:cloud_kitchen_app/models/restaurant_model.dart';
import 'package:cloud_kitchen_app/services/auth_service.dart';
import 'package:cloud_kitchen_app/services/restaurant_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:geolocator/geolocator.dart';

class RestaurantRegistrationController extends ChangeNotifier {
  User? user = AuthService().getcurrentuser();

  final TextEditingController restaurantNameController =
      TextEditingController();

  String? foodPreference;
  void setFoodPreference(String? preference) {
    foodPreference = preference;
    notifyListeners();
  }

  final TextEditingController phoneController = TextEditingController();

  File? restaurantImage;
  void setRestaurantImage(File? image) {
    restaurantImage = image;
    notifyListeners();
  }

  String? imageUrl;

  int? avgTime;
  void setAvgTime(int? time) {
    avgTime = time;
    notifyListeners();
  }

  TimeOfDay? openTime;
  void setOpenTime(TimeOfDay? time) {
    openTime = time;
    notifyListeners();
  }

  TimeOfDay? closeTime;
  void setCloseTime(TimeOfDay? time) {
    closeTime = time;
    notifyListeners();
  }

  GeoPoint? latLong;
  bool isLoadingLocation = false;
  void setIsLoadingLocation(bool value) {
    isLoadingLocation = value;
    notifyListeners();
  }

  final TextEditingController pincodeController = TextEditingController();

  final TextEditingController googleMapLinkController = TextEditingController();

  final TextEditingController restaurantPolicyController =
      TextEditingController();

  RestaurantRegistrationController() {
    restaurantNameController.addListener(() => notifyListeners());
    phoneController.addListener(() => notifyListeners());
    pincodeController.addListener(() => notifyListeners());
    googleMapLinkController.addListener(() => notifyListeners());
    restaurantPolicyController.addListener(() => notifyListeners());
  }

  Future<Position> _determinePosition() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Future.error('Location services are disabled.');
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error('Location permissions are denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return Future.error(
          'Location permissions are permanently denied, cannot request.');
    }

    return await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
  }

  Future<void> saveLocation() async {
    setIsLoadingLocation(true);
    Position position = await _determinePosition();

    GeoPoint geoPoint = GeoPoint(position.latitude, position.longitude);

    latLong = geoPoint;
    setIsLoadingLocation(false);
    print('Latitude: ${position.latitude}, Longitude: ${position.longitude}');
    notifyListeners();
  }

  bool isValid() {
    if (restaurantNameController.text.isEmpty) {
      return false;
    } else if (foodPreference == null) {
      return false;
    } else if (phoneController.text.isEmpty ||
        phoneController.text.length != 10) {
      return false;
    } else if (restaurantImage == null) {
      return false;
    } else if (avgTime == null) {
      return false;
    } else if (openTime == null) {
      return false;
    } else if (closeTime == null) {
      return false;
    } else if (latLong == null) {
      return false;
    } else if (pincodeController.text.isEmpty ||
        pincodeController.text.length != 6) {
      return false;
    } else if (googleMapLinkController.text.isEmpty) {
      return false;
    } else if (restaurantPolicyController.text.isEmpty) {
      return false;
    } else {
      return true;
    }
  }

  Future<void> saveRestaurantDetails() async {
    if (!isValid()) return;
    LoaderOverlay.show();

    int phoneNumber;
    try {
      phoneNumber = int.parse(phoneController.text.trim());
    } catch (e) {
      print('Error parsing phone number: $e');
      return;
    }

    int pincode;
    try {
      pincode = int.parse(pincodeController.text.trim());
    } catch (e) {
      print('Error parsing pincode: $e');
      return;
    }

    RestaurantModel restaurant = RestaurantModel(
      isFeatured: false,
      isApproved: false,
      restaurantName: restaurantNameController.text.trim(),
      foodPreference: foodPreference!,
      restaurantNumber: phoneNumber,
      averageDeliveryTime: avgTime!,
      restaurantOpenTime: openTime!,
      restaurantCloseTime: closeTime!,
      restaurantLatLng: latLong!,
      pincode: pincode,
      gmapUrl: googleMapLinkController.text.trim(),
      restaurantPolicy: restaurantPolicyController.text.trim(),
      reviewCount: 0,
      rating: 0,
      createdOn: DateTime.now(),
      lastUpdatedOn: DateTime.now(),
    );

    try {
      final storageRef =
          FirebaseStorage.instance.ref().child('restaurant_pic/${user!.uid}');
      await storageRef.putFile(restaurantImage!);
      final imageUrl = await storageRef.getDownloadURL();
      print('Image URL: $imageUrl');
      restaurant.restaurantPhotoURL = imageUrl;
      restaurant.restaurantPhotoRef = storageRef.fullPath;

      final bool isSaved =
          await RestaurantService().saveRestaurantInfo(restaurant);

      LoaderOverlay.hide();

      if (isSaved) {
        Fluttertoast.showToast(
          msg: "Information saved successfully",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          timeInSecForIosWeb: 1,
          textColor: Colors.white,
          fontSize: 16.0,
        );
        clearFields();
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
      debugPrint('Error saving restaurant info: $e\nStack trace: $stackTrace');

      LoaderOverlay.hide();
    }
  }

  void clearFields() {
    restaurantNameController.clear();
    foodPreference = null;
    phoneController.clear();
    restaurantImage = null;
    avgTime = null;
    openTime = null;
    closeTime = null;
    latLong = null;
    pincodeController.clear();
    googleMapLinkController.clear();
    restaurantPolicyController.clear();
    notifyListeners();
  }
}
