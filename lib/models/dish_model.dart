import 'package:cloud_firestore/cloud_firestore.dart';

class DishModel {
  String dishName;
  String dishPrice;
  bool dishInStock;
  String? foodPreference;
  String? dishPhotoRef;
  String? dishPhotoURL;
  String? docID;
  DateTime createdOn;
  DateTime lastUpdatedOn;
  String? restaurantDocID;

  DishModel({
    required this.dishName,
    required this.dishPrice,
    required this.dishInStock,
    this.foodPreference,
    this.dishPhotoRef,
    this.dishPhotoURL,
    this.docID,
    required this.createdOn,
    required this.lastUpdatedOn,
    this.restaurantDocID,
  });

  factory DishModel.fromMap(Map<String, dynamic> map) {
    return DishModel(
      dishName: map['dishName'] ?? '',
      dishPrice: map['dishPrice'] ?? '',
      dishInStock: map['dishInStock'] ?? false,
      foodPreference: map['foodPreference'],
      dishPhotoRef: map['dishPhotoRef'] ?? '',
      dishPhotoURL: map['dishPhotoURL'] ?? '',
      docID: map['docID'] ?? '',
      createdOn: (map['createdOn'] is Timestamp)
          ? (map['createdOn'] as Timestamp).toDate()
          : (map['createdOn'] ?? DateTime.now()),
      lastUpdatedOn: (map['lastUpdatedOn'] is Timestamp)
          ? (map['lastUpdatedOn'] as Timestamp).toDate()
          : (map['lastUpdatedOn'] ?? DateTime.now()),
      restaurantDocID: map['restaurantDocID'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'dishName': dishName,
      'dishPrice': dishPrice,
      'dishInStock': dishInStock,
      'foodPreference': foodPreference,
      'dishPhotoRef': dishPhotoRef,
      'dishPhotoURL': dishPhotoURL,
      'docID': docID,
      'createdOn': Timestamp.fromDate(createdOn),
      'lastUpdatedOn': Timestamp.fromDate(lastUpdatedOn),
      'restaurantDocID': restaurantDocID,
    };
  }

  DishModel copyWith({
    String? dishName,
    String? dishPrice,
    bool? dishInStock,
    String? foodPreference,
    String? dishPhotoRef,
    String? dishPhotoURL,
    String? docID,
    DateTime? createdOn,
    DateTime? lastUpdatedOn,
    String? restaurantDocID,
  }) {
    return DishModel(
      dishName: dishName ?? this.dishName,
      dishPrice: dishPrice ?? this.dishPrice,
      dishInStock: dishInStock ?? this.dishInStock,
      foodPreference: foodPreference ?? this.foodPreference,
      dishPhotoRef: dishPhotoRef ?? this.dishPhotoRef,
      dishPhotoURL: dishPhotoURL ?? this.dishPhotoURL,
      docID: docID ?? this.docID,
      createdOn: createdOn ?? this.createdOn,
      lastUpdatedOn: lastUpdatedOn ?? this.lastUpdatedOn,
      restaurantDocID: restaurantDocID ?? this.restaurantDocID,
    );
  }
}
