import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class RestaurantModel {
  String? docId;
  String? restaurantID;
  String restaurantName;
  String foodPreference;
  num restaurantNumber;
  String? restaurantPhotoRef;
  String? restaurantPhotoURL;
  TimeOfDay averageDeliveryTime;
  TimeOfDay restaurantOpenTime;
  TimeOfDay restaurantCloseTime;
  GeoPoint restaurantLatLng;
  num pincode;
  String gmapUrl;
  String restaurantPolicy;
  DateTime createdOn;
  DateTime lastUpdatedOn;

  RestaurantModel({
    this.docId,
    this.restaurantID,
    required this.restaurantName,
    required this.foodPreference,
    required this.restaurantNumber,
    this.restaurantPhotoRef,
    this.restaurantPhotoURL,
    required this.averageDeliveryTime,
    required this.restaurantOpenTime,
    required this.restaurantCloseTime,
    required this.restaurantLatLng,
    required this.pincode,
    required this.gmapUrl,
    required this.restaurantPolicy,
    required this.createdOn,
    required this.lastUpdatedOn,
  });

  Map<String, dynamic> toMap() {
    final map = {
      'docId': docId,
      'restaurantID': restaurantID,
      'restaurantName': restaurantName,
      'foodPreference': foodPreference,
      'restaurantNumber': restaurantNumber,
      'restaurantPhotoRef': restaurantPhotoRef,
      'restaurantPhotoURL': restaurantPhotoURL,
      'averageDeliveryTime': Timestamp.fromDate(DateTime(
          2023, 1, 1, averageDeliveryTime.hour, averageDeliveryTime.minute)),
      'restaurantOpenTime': Timestamp.fromDate(DateTime(
          2023, 1, 1, restaurantOpenTime.hour, restaurantOpenTime.minute)),
      'restaurantCloseTime': Timestamp.fromDate(DateTime(
          2023, 1, 1, restaurantCloseTime.hour, restaurantCloseTime.minute)),
      'restaurantLatLng': restaurantLatLng,
      'pincode': pincode,
      'gmapUrl': gmapUrl,
      'restaurantPolicy': restaurantPolicy,
      'createdOn': createdOn,
      'lastUpdatedOn': lastUpdatedOn,
    };

    return map;
  }
}
