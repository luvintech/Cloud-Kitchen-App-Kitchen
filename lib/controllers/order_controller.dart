import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_kitchen_app/constants/app_enums.dart';
import 'package:cloud_kitchen_app/features/bottom_sheets/accepted_successfully_bottomsheet.dart';
import 'package:cloud_kitchen_app/features/bottom_sheets/cancelled_successfully_bottomsheet.dart';
import 'package:cloud_kitchen_app/features/bottom_sheets/delivered_successfully_bottomsheet.dart';
import 'package:cloud_kitchen_app/features/loader_overlay/loader_overlay.dart';
import 'package:cloud_kitchen_app/models/order_model.dart';
import 'package:cloud_kitchen_app/models/user_model.dart';
import 'package:cloud_kitchen_app/services/auth_service.dart';
import 'package:cloud_kitchen_app/services/order_service.dart';
import 'package:cloud_kitchen_app/services/user_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class OrderController extends ChangeNotifier {
  StreamSubscription? orderSubscription;
  User? user = AuthService().getcurrentuser();
  bool isLoading = true;
  int itemLimit = 5;
  void increaseItemLimit() {
    itemLimit += 5;
    notifyListeners();
    listenOrders();
  }

  int? totalCount;

  void setLoading(bool value) {
    isLoading = value;
    notifyListeners();
  }

  void getTotalCount() async {
    totalCount = await OrderService().getTotalOrderCount();
    print("Total Count: $totalCount");
    notifyListeners();
  }

  List<UserData> users = [];
  void fetchUsers() async {
    users = await UserService().getAllUsers();
    print("Fetched ${users.length} users");
    notifyListeners();
  }

  String getUserName(String userId) {
    try {
      final user = users.firstWhere((user) => user.docID == userId);
      return "${user.firstName} ${user.lastName ?? ''}";
    } catch (e) {
      print("Error fetching user name: $e");
      return "";
    }
  }

  String getUserMobile(String userId) {
    try {
      final user = users.firstWhere((user) => user.docID == userId);
      return user.mobileNumber ?? "";
    } catch (e) {
      print("Error fetching user mobile: $e");
      return "";
    }
  }

  List<OrderModel> orders = [];

  void listenOrders() {
    orderSubscription?.cancel();
    orderSubscription =
        OrderService().listenOrders(limit: itemLimit).listen((snapshot) {
      print("Order Snapshot: ${snapshot.docs.length}");
      setLoading(true);
      for (var doc in snapshot.docChanges) {
        final order =
            OrderModel.fromMap(doc.doc.data() as Map<String, dynamic>);
        if (doc.type == DocumentChangeType.added) {
          final index = orders.indexWhere((a) => a.docId == order.docId);
          if (index == -1) {
            orders.add(order);
          }
        } else if (doc.type == DocumentChangeType.modified) {
          final index = orders.indexWhere((a) => a.docId == order.docId);
          if (index != -1) {
            if (orders[index] != order) {
              orders[index] = order;
            }
          }
        } else if (doc.type == DocumentChangeType.removed) {
          orders.removeWhere((a) => a.docId == order.docId);
        }
      }
      orders.sort((a, b) => b.orderDate.compareTo(a.orderDate));
      isLoading = false;
      getTotalCount();
      notifyListeners();
    });
  }

  Future<void> rejectOrder(BuildContext context, String orderId) async {
    LoaderOverlay.show();
    final bool isSuccess = await OrderService()
        .updateOrderStatus(orderId: orderId, status: OrderStatus.rejected);

    if (isSuccess) {
      LoaderOverlay.hide();
      Navigator.pop(context);
      CancelledSuccessfullyBottomsheet.show(context);
    } else {
      LoaderOverlay.hide();
      Navigator.pop(context);
      Fluttertoast.showToast(
        msg: "Failed to cancel order",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 1,
        backgroundColor: Colors.red,
        textColor: Colors.white,
        fontSize: 16,
      );
    }
  }

  Future<void> deliverOrder(BuildContext context, String orderId) async {
    LoaderOverlay.show();
    final bool isSuccess = await OrderService()
        .updateOrderStatus(orderId: orderId, status: OrderStatus.delivered);

    if (isSuccess) {
      LoaderOverlay.hide();
      Navigator.pop(context);
      DeliveredSuccessfullyBottomsheet.show(context);
    } else {
      LoaderOverlay.hide();
      Navigator.pop(context);
      Fluttertoast.showToast(
        msg: "Failed to change order status",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 1,
        backgroundColor: Colors.red,
        textColor: Colors.white,
        fontSize: 16,
      );
    }
  }

  Future<void> acceptOrder(
      BuildContext context, String orderId, TimeOfDay timeOfDelivery) async {
    LoaderOverlay.show();
    final bool isSuccess = await OrderService().updateOrderStatus(
        orderId: orderId,
        status: OrderStatus.accepted,
        timeOfDelivery: timeOfDelivery);

    if (isSuccess) {
      LoaderOverlay.hide();
      Navigator.pop(context);
      AcceptedSuccessfullyBottomsheet().show(context);
    } else {
      LoaderOverlay.hide();
      Navigator.pop(context);
      Fluttertoast.showToast(
        msg: "Failed to accept order",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 1,
        backgroundColor: Colors.red,
        textColor: Colors.white,
        fontSize: 16,
      );
    }
  }

  OrderController() {
    getTotalCount();
    fetchUsers();
    listenOrders();
  }

  void clearDatas() {
    orderSubscription?.cancel();
    orders.clear();
    itemLimit = 5;
    totalCount = null;
  }

  @override
  void dispose() {
    orderSubscription?.cancel();
    orders.clear();
    super.dispose();
  }
}
