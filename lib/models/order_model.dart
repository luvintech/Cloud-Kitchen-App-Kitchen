import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class OrderItemModel {
  String menuItemId;
  String dishName;
  String dishPhotoURL;
  String dishPrice;
  int quantity;

  OrderItemModel({
    required this.menuItemId,
    required this.dishName,
    required this.dishPhotoURL,
    required this.dishPrice,
    required this.quantity,
  });

  factory OrderItemModel.fromMap(Map<String, dynamic> map) {
    return OrderItemModel(
      menuItemId: map['menuItemId'] ?? '',
      dishName: map['dishName'] ?? '',
      dishPhotoURL: map['dishPhotoURL'] ?? '',
      dishPrice: map['dishPrice'] ?? '',
      quantity: map['quantity'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'menuItemId': menuItemId,
      'dishName': dishName,
      'dishPhotoURL': dishPhotoURL,
      'dishPrice': dishPrice,
      'quantity': quantity,
    };
  }

  OrderItemModel copyWith({
    String? menuItemId,
    String? dishName,
    String? dishPhotoURL,
    String? dishPrice,
    int? quantity,
  }) {
    return OrderItemModel(
      menuItemId: menuItemId ?? this.menuItemId,
      dishName: dishName ?? this.dishName,
      dishPhotoURL: dishPhotoURL ?? this.dishPhotoURL,
      dishPrice: dishPrice ?? this.dishPrice,
      quantity: quantity ?? this.quantity,
    );
  }
}

class OrderModel {
  String? docId;
  String? orderId;
  String userId;
  String restaurantId;
  String restaurantName;
  String restaurantPhoneNumber;
  String restaurantMapUrl;
  String status;
  DateTime orderDate;
  int orderTimestamp;
  List<OrderItemModel> items;
  double subtotal;
  double tax;
  double discount;
  double total;
  DateTime createdAt;
  DateTime updatedAt;
  TimeOfDay? timeOfDelivery;
  DateTime? approvedTime;
  DateTime? cancelledTime;
  DateTime? rejectedTime;
  DateTime? deliveredTime;
  num? rating;
  int? reviewCount;

  OrderModel(
      {this.docId,
      this.orderId,
      required this.userId,
      required this.restaurantId,
      required this.restaurantName,
      required this.restaurantPhoneNumber,
      required this.restaurantMapUrl,
      required this.status,
      required this.orderDate,
      required this.orderTimestamp,
      required this.items,
      required this.subtotal,
      required this.tax,
      required this.discount,
      required this.total,
      required this.createdAt,
      required this.updatedAt,
      this.timeOfDelivery,
      this.approvedTime,
      this.cancelledTime,
      this.rejectedTime,
      this.deliveredTime,
      this.rating,
      this.reviewCount});

  factory OrderModel.fromMap(Map<String, dynamic> map) {
    return OrderModel(
        docId: map['docId'] ?? '',
        orderId: map['orderId'] ?? '',
        userId: map['userId'] ?? '',
        restaurantId: map['restaurantId'] ?? '',
        restaurantName: map['restaurantName'] ?? '',
        restaurantPhoneNumber: map['restaurantPhoneNumber'] ?? '',
        restaurantMapUrl: map['restaurantMapUrl'] ?? '',
        status: map['status'] ?? '',
        orderDate: (map['orderDate'] is Timestamp)
            ? (map['orderDate'] as Timestamp).toDate()
            : (map['orderDate'] ?? DateTime.now()),
        orderTimestamp: map['orderTimestamp'] ?? 0,
        items: (map['items'] as List<dynamic>?)
                ?.map((item) =>
                    OrderItemModel.fromMap(item as Map<String, dynamic>))
                .toList() ??
            [],
        subtotal: (map['subtotal'] ?? 0).toDouble(),
        tax: (map['tax'] ?? 0).toDouble(),
        discount: (map['discount'] ?? 0).toDouble(),
        total: (map['total'] ?? 0).toDouble(),
        createdAt: (map['createdAt'] is Timestamp)
            ? (map['createdAt'] as Timestamp).toDate()
            : (map['createdAt'] ?? DateTime.now()),
        updatedAt: (map['updatedAt'] is Timestamp)
            ? (map['updatedAt'] as Timestamp).toDate()
            : (map['updatedAt'] ?? DateTime.now()),
        timeOfDelivery: map['timeOfDelivery'] != null
            ? _timeOfDayFromTimestamp(map['timeOfDelivery'])
            : null,
        approvedTime: map['approvedTime'] != null
            ? (map['approvedTime'] is Timestamp)
                ? (map['approvedTime'] as Timestamp).toDate()
                : map['approvedTime']
            : null,
        cancelledTime: map['cancelledTime'] != null
            ? (map['cancelledTime'] is Timestamp)
                ? (map['cancelledTime'] as Timestamp).toDate()
                : map['cancelledTime']
            : null,
        rejectedTime: map['rejectedTime'] != null
            ? (map['rejectedTime'] is Timestamp)
                ? (map['rejectedTime'] as Timestamp).toDate()
                : map['rejectedTime']
            : null,
        deliveredTime: map['deliveredTime'] != null
            ? (map['deliveredTime'] is Timestamp)
                ? (map['deliveredTime'] as Timestamp).toDate()
                : map['deliveredTime']
            : null,
        reviewCount: map['reviewCount'],
        rating: map['rating']);
  }

  Map<String, dynamic> toMap() {
    return {
      'docId': docId,
      'orderId': orderId,
      'userId': userId,
      'restaurantId': restaurantId,
      'restaurantName': restaurantName,
      'restaurantPhoneNumber': restaurantPhoneNumber,
      'restaurantMapUrl': restaurantMapUrl,
      'status': status,
      'orderDate': Timestamp.fromDate(orderDate),
      'orderTimestamp': orderTimestamp,
      'items': items.map((item) => item.toMap()).toList(),
      'subtotal': subtotal,
      'tax': tax,
      'discount': discount,
      'total': total,
      'createdAt': Timestamp.fromDate(createdAt),
      'updatedAt': Timestamp.fromDate(updatedAt),
      'timeOfDelivery': timeOfDelivery != null
          ? Timestamp.fromDate(
              DateTime(orderDate.year, orderDate.month, orderDate.day,
                  timeOfDelivery!.hour, timeOfDelivery!.minute),
            )
          : null,
      'approvedTime':
          approvedTime != null ? Timestamp.fromDate(approvedTime!) : null,
      'cancelledTime':
          cancelledTime != null ? Timestamp.fromDate(cancelledTime!) : null,
      'rejectedTime':
          rejectedTime != null ? Timestamp.fromDate(rejectedTime!) : null,
      'deliveredTime':
          deliveredTime != null ? Timestamp.fromDate(deliveredTime!) : null,
      'rating': rating,
      'reviewCount': reviewCount
    };
  }

  static TimeOfDay _timeOfDayFromTimestamp(dynamic timestamp) {
    if (timestamp is Timestamp) {
      final dateTime = timestamp.toDate();
      return TimeOfDay(hour: dateTime.hour, minute: dateTime.minute);
    }
    return const TimeOfDay(hour: 0, minute: 0);
  }

  OrderModel copyWith(
      {String? docId,
      String? orderId,
      String? userId,
      String? restaurantId,
      String? restaurantName,
      String? restaurantPhoneNumber,
      String? restaurantMapUrl,
      String? status,
      DateTime? orderDate,
      int? orderTimestamp,
      List<OrderItemModel>? items,
      double? subtotal,
      double? tax,
      double? discount,
      double? total,
      DateTime? createdAt,
      DateTime? updatedAt,
      TimeOfDay? timeOfDelivery,
      DateTime? approvedTime,
      DateTime? cancelledTime,
      DateTime? rejectedTime,
      DateTime? deliveredTime,
      num? rating,
      int? reviewCount}) {
    return OrderModel(
        docId: docId ?? this.docId,
        orderId: orderId ?? this.orderId,
        userId: userId ?? this.userId,
        restaurantId: restaurantId ?? this.restaurantId,
        restaurantName: restaurantName ?? this.restaurantName,
        restaurantPhoneNumber:
            restaurantPhoneNumber ?? this.restaurantPhoneNumber,
        restaurantMapUrl: restaurantMapUrl ?? this.restaurantMapUrl,
        status: status ?? this.status,
        orderDate: orderDate ?? this.orderDate,
        orderTimestamp: orderTimestamp ?? this.orderTimestamp,
        items: items ?? this.items,
        subtotal: subtotal ?? this.subtotal,
        tax: tax ?? this.tax,
        discount: discount ?? this.discount,
        total: total ?? this.total,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        timeOfDelivery: timeOfDelivery ?? this.timeOfDelivery,
        approvedTime: approvedTime ?? this.approvedTime,
        cancelledTime: cancelledTime ?? this.cancelledTime,
        rejectedTime: rejectedTime ?? this.rejectedTime,
        deliveredTime: deliveredTime ?? this.deliveredTime,
        reviewCount: reviewCount ?? this.reviewCount,
        rating: rating ?? this.rating);
  }
}
