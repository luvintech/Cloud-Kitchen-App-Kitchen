import 'package:cloud_firestore/cloud_firestore.dart';

class UserData {
  final String firstName;
  final String? lastName;
  final String? mobileNumber;
  final String? email;
  final String? createdBy;
  final DateTime? createdOn;
  final String? lastUpdateBy;
  final DateTime? lastUpdatedOn;
  String? docID;
  String? userID;
  GeoPoint? userLocation;
  String? fcmToken;

  UserData(
      {required this.firstName,
      this.lastName,
      this.mobileNumber,
      this.email,
      this.createdBy,
      this.createdOn,
      this.lastUpdateBy,
      this.lastUpdatedOn,
      this.docID,
      this.fcmToken,
      this.userID,
      this.userLocation});

  factory UserData.fromMap(Map<String, dynamic> map, String documentId) {
    return UserData(
        firstName: map['firstName'] ?? '',
        lastName: map['lastName'],
        mobileNumber: map['mobileNumber'] ?? 0,
        email: map['email'],
        createdBy: map['createdBy'] ?? '',
        createdOn: (map['createdOn'] as Timestamp).toDate(),
        lastUpdateBy: map['lastUpdateBy'] ?? '',
        lastUpdatedOn: (map['lastUpdatedOn'] as Timestamp).toDate(),
        docID: documentId,
        userID: map['userID'] ?? '',
        userLocation: map['userLocation'] as GeoPoint?,
        fcmToken: map['fcmToken']);
  }

  Map<String, dynamic> toMap() {
    return {
      'firstName': firstName,
      'lastName': lastName,
      'mobileNumber': mobileNumber,
      'email': email,
      'createdBy': createdBy,
      'createdOn': createdOn,
      'lastUpdateBy': lastUpdateBy,
      'lastUpdatedOn': lastUpdatedOn,
      'docID': docID,
      'userID': userID,
      'userLocation': userLocation,
      'fcmToken': fcmToken
    };
  }
}
