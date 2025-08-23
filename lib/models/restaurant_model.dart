import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_kitchen_app/constants/app_enums.dart';
import 'package:flutter/material.dart';

class RestaurantModel {
  final String? docId;
  final String? restaurantID;
  final String restaurantName;
  final FoodPreference foodPreference;
  final num restaurantNumber;
  final String restaurantPhotoRef;
  final String restaurantPhotoURL;
  final TimeOfDay averageDeliveryTime;
  final TimeOfDay restaurantOpenTime;
  final TimeOfDay restaurantCloseTime;
  final GeoPoint reataurantLatLng;
  final num pincode;
  final String gmapUrl;
  final String reataurantPolicy;
  final DateTime createdOn;
  final DateTime lastUpdatedOn;

  RestaurantModel({
    this.docId,
    this.restaurantID,
    required this.restaurantName,
    required this.foodPreference,
    required this.restaurantNumber,
    required this.restaurantPhotoRef,
    required this.restaurantPhotoURL,
    required this.averageDeliveryTime,
    required this.restaurantOpenTime,
    required this.restaurantCloseTime,
    required this.reataurantLatLng,
    required this.pincode,
    required this.gmapUrl,
    required this.reataurantPolicy,
    required this.createdOn,
    required this.lastUpdatedOn,
  });

  Map<String, dynamic> toMap() {
    final map = {
      'docId': docId,
      'restaurantID': restaurantID,
      'restaurantName': restaurantName,
      'foodPreference': foodPreference.name,
      'restaurantNumber': restaurantNumber,
      'restaurantPhotoRef': restaurantPhotoRef,
      'restaurantPhotoURL': restaurantPhotoURL,
      'averageDeliveryTime': averageDeliveryTime,
      'restaurantOpenTime': restaurantOpenTime,
      'restaurantCloseTime': restaurantCloseTime,
      'reataurantLatLng': reataurantLatLng,
      'pincode': pincode,
      'gmapUrl': gmapUrl,
      'reataurantPolicy': reataurantPolicy,
      'createdOn': createdOn,
      'lastUpdatedOn': lastUpdatedOn,
    };

    return map;
  }
}
