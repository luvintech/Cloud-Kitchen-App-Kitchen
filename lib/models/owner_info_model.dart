import 'package:cloud_firestore/cloud_firestore.dart';

class OwnerInfoModel {
  String firstName;
  String? lastName;
  String? email;
  String mobileNumber;
  String fcmToken;
  String? docId;
  String? ownerId;
  DateTime createdOn;
  DateTime updatedOn;

  OwnerInfoModel({
    required this.firstName,
    this.lastName,
    this.email,
    required this.mobileNumber,
    required this.fcmToken,
    this.docId,
    this.ownerId,
    required this.createdOn,
    required this.updatedOn,
  });

  factory OwnerInfoModel.fromJson(Map<String, dynamic> json) {
    return OwnerInfoModel(
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String?,
      email: json['email'] as String?,
      mobileNumber: json['mobileNumber'] as String,
      fcmToken: json['fcmToken'] as String,
      docId: json['docId'] as String?,
      ownerId: json['ownerId'] as String?,
      createdOn: _dateTimeFromTimestamp(json['createdOn']),
      updatedOn: _dateTimeFromTimestamp(json['updatedOn']),
    );
  }

  static DateTime _dateTimeFromTimestamp(dynamic timestamp) {
    if (timestamp is Timestamp) {
      return timestamp.toDate();
    }
    return DateTime.now();
  }

  Map<String, dynamic> toMap() {
    return {
      'firstName': firstName,
      'lastName': lastName,
      'email': email,
      'mobileNumber': mobileNumber,
      'fcmToken': fcmToken,
      'docId': docId,
      'ownerId': ownerId,
      'createdOn': createdOn,
      'updatedOn': updatedOn,
    };
  }

  OwnerInfoModel copyWith({
    String? firstName,
    String? lastName,
    String? email,
    String? mobileNumber,
    String? fcmToken,
    String? docId,
    String? ownerId,
    DateTime? createdOn,
    DateTime? updatedOn,
  }) {
    return OwnerInfoModel(
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      email: email ?? this.email,
      mobileNumber: mobileNumber ?? this.mobileNumber,
      fcmToken: fcmToken ?? this.fcmToken,
      docId: docId ?? this.docId,
      ownerId: ownerId ?? this.ownerId,
      createdOn: createdOn ?? this.createdOn,
      updatedOn: updatedOn ?? this.updatedOn,
    );
  }
}
