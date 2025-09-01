import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class RestaurantModel {
  String? docId;
  String? restaurantID;
  String? ownerId;
  bool isFeatured;
  bool isApproved;
  String restaurantName;
  String foodPreference;
  num restaurantNumber;
  String? restaurantPhotoRef;
  String? restaurantPhotoURL;
  int averageDeliveryTime;
  TimeOfDay restaurantOpenTime;
  TimeOfDay restaurantCloseTime;
  GeoPoint restaurantLatLng;
  num pincode;
  String gmapUrl;
  String restaurantPolicy;
  int reviewCount;
  double rating;
  DateTime createdOn;
  DateTime lastUpdatedOn;

  RestaurantModel({
    this.docId,
    this.restaurantID,
    this.ownerId,
    required this.isFeatured,
    required this.isApproved,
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
    required this.reviewCount,
    required this.rating,
    required this.createdOn,
    required this.lastUpdatedOn,
  });

  Map<String, dynamic> toMap() {
    final map = {
      'docId': docId,
      'restaurantID': restaurantID,
      'ownerId': ownerId,
      'isFeatured': isFeatured,
      'isApproved': isApproved,
      'restaurantName': restaurantName,
      'foodPreference': foodPreference,
      'restaurantNumber': restaurantNumber,
      'restaurantPhotoRef': restaurantPhotoRef,
      'restaurantPhotoURL': restaurantPhotoURL,
      'averageDeliveryTime': averageDeliveryTime,
      'restaurantOpenTime': Timestamp.fromDate(DateTime(
          2023, 1, 1, restaurantOpenTime.hour, restaurantOpenTime.minute)),
      'restaurantCloseTime': Timestamp.fromDate(DateTime(
          2023, 1, 1, restaurantCloseTime.hour, restaurantCloseTime.minute)),
      'restaurantLatLng': restaurantLatLng,
      'pincode': pincode,
      'gmapUrl': gmapUrl,
      'restaurantPolicy': restaurantPolicy,
      'reviewCount': reviewCount,
      'rating': rating,
      'createdOn': createdOn,
      'lastUpdatedOn': lastUpdatedOn,
    };

    return map;
  }

  factory RestaurantModel.fromJson(Map<String, dynamic> json) {
    return RestaurantModel(
      docId: json['docId'],
      restaurantID: json['restaurantID'],
      ownerId: json['ownerId'],
      isFeatured: json['isFeatured'] ?? false,
      isApproved: json['isApproved'] ?? false,
      restaurantName: json['restaurantName'] ?? '',
      foodPreference: json['foodPreference'] ?? '',
      restaurantNumber: json['restaurantNumber'] ?? 0,
      restaurantPhotoRef: json['restaurantPhotoRef'],
      restaurantPhotoURL: json['restaurantPhotoURL'],
      averageDeliveryTime: json['averageDeliveryTime'] ?? 0,
      restaurantOpenTime: _timeOfDayFromTimestamp(json['restaurantOpenTime']),
      restaurantCloseTime: _timeOfDayFromTimestamp(json['restaurantCloseTime']),
      restaurantLatLng: json['restaurantLatLng'] ?? const GeoPoint(0, 0),
      pincode: json['pincode'] ?? 0,
      gmapUrl: json['gmapUrl'] ?? '',
      restaurantPolicy: json['restaurantPolicy'] ?? '',
      reviewCount: json['reviewCount'] ?? 0,
      rating: (json['rating'] != null) ? (json['rating'] as num).toDouble() : 0,
      createdOn: _dateTimeFromTimestamp(json['createdOn']),
      lastUpdatedOn: _dateTimeFromTimestamp(json['lastUpdatedOn']),
    );
  }

  static TimeOfDay _timeOfDayFromTimestamp(dynamic timestamp) {
    if (timestamp is Timestamp) {
      final dateTime = timestamp.toDate();
      return TimeOfDay(hour: dateTime.hour, minute: dateTime.minute);
    }
    return const TimeOfDay(hour: 0, minute: 0);
  }

  static DateTime _dateTimeFromTimestamp(dynamic timestamp) {
    if (timestamp is Timestamp) {
      return timestamp.toDate();
    }
    return DateTime.now();
  }

  RestaurantModel copyWith({
    String? docId,
    String? restaurantID,
    String? ownerId,
    bool? isFeatured,
    bool? isApproved,
    String? restaurantName,
    String? foodPreference,
    num? restaurantNumber,
    String? restaurantPhotoRef,
    String? restaurantPhotoURL,
    int? averageDeliveryTime,
    TimeOfDay? restaurantOpenTime,
    TimeOfDay? restaurantCloseTime,
    GeoPoint? restaurantLatLng,
    num? pincode,
    String? gmapUrl,
    String? restaurantPolicy,
    int? reviewCount,
    double? rating,
    DateTime? createdOn,
    DateTime? lastUpdatedOn,
  }) {
    return RestaurantModel(
      docId: docId ?? this.docId,
      restaurantID: restaurantID ?? this.restaurantID,
      ownerId: ownerId ?? this.ownerId,
      isFeatured: isFeatured ?? this.isFeatured,
      isApproved: isApproved ?? this.isApproved,
      restaurantName: restaurantName ?? this.restaurantName,
      foodPreference: foodPreference ?? this.foodPreference,
      restaurantNumber: restaurantNumber ?? this.restaurantNumber,
      restaurantPhotoRef: restaurantPhotoRef ?? this.restaurantPhotoRef,
      restaurantPhotoURL: restaurantPhotoURL ?? this.restaurantPhotoURL,
      averageDeliveryTime: averageDeliveryTime ?? this.averageDeliveryTime,
      restaurantOpenTime: restaurantOpenTime ?? this.restaurantOpenTime,
      restaurantCloseTime: restaurantCloseTime ?? this.restaurantCloseTime,
      restaurantLatLng: restaurantLatLng ?? this.restaurantLatLng,
      pincode: pincode ?? this.pincode,
      gmapUrl: gmapUrl ?? this.gmapUrl,
      restaurantPolicy: restaurantPolicy ?? this.restaurantPolicy,
      reviewCount: reviewCount ?? this.reviewCount,
      rating: rating ?? this.rating,
      createdOn: createdOn ?? this.createdOn,
      lastUpdatedOn: lastUpdatedOn ?? this.lastUpdatedOn,
    );
  }
}
