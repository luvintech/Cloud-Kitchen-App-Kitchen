import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_kitchen_app/constants/app_enums.dart';
import 'package:cloud_kitchen_app/services/auth_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class OrderService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  User? user = AuthService().getcurrentuser();

  Future<int> getTotalOrderCount() async {
    try {
      final querySnapshot = await _firestore
          .collection('orders')
          .where('restaurantId', isEqualTo: user!.uid)
          .get();
      return querySnapshot.size;
    } catch (e) {
      print('Error getting total order count: $e');
      return 0;
    }
  }

  Stream<QuerySnapshot> listenOrders({required int limit}) {
    Query query = _firestore
        .collection('orders')
        .where('restaurantId', isEqualTo: user!.uid);
    query = query.orderBy('orderDate', descending: true);

    query = query.limit(limit);
    return query.snapshots();
  }

  Future<bool> updateOrderStatus({
    required String orderId,
    required OrderStatus status,
    TimeOfDay? timeOfDelivery,
  }) async {
    try {
      final docRef = _firestore.collection('orders').doc(orderId);
      await docRef.update(_parseOrderStatusToUpdate(status, timeOfDelivery));
      return true;
    } catch (e) {
      print('Error updating order status: $e');
      return false;
    }
  }

  Map<Object, Object?> _parseOrderStatusToUpdate(
      OrderStatus status, TimeOfDay? timeOfDelivery) {
    switch (status) {
      case OrderStatus.waiting:
        return {
          'status': 'Waiting for approval',
          'approvedTime': null,
          'rejectedTime': null,
          'cancelledTime': null,
        };
      case OrderStatus.accepted:
        return {
          'status': 'Accepted',
          'approvedTime': DateTime.now(),
          'rejectedTime': null,
          'cancelledTime': null,
          'timeOfDelivery': timeOfDelivery != null
              ? Timestamp.fromDate(DateTime(
                  DateTime.now().year,
                  DateTime.now().month,
                  DateTime.now().day,
                  timeOfDelivery.hour,
                  timeOfDelivery.minute,
                ))
              : null,
        };
      case OrderStatus.rejected:
        return {
          'status': 'Rejected',
          'approvedTime': null,
          'rejectedTime': DateTime.now(),
          'cancelledTime': null,
        };
      case OrderStatus.cancelled:
        return {
          'status': 'Cancelled',
          'approvedTime': null,
          'rejectedTime': null,
          'cancelledTime': DateTime.now(),
        };
      case OrderStatus.delivered:
        return {
          'status': 'Delivered',
          'deliveredTime': DateTime.now(),
        };
    }
  }
}
