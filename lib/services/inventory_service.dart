import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_kitchen_app/models/dish_model.dart';
import 'package:cloud_kitchen_app/services/auth_service.dart';
import 'package:firebase_auth/firebase_auth.dart';

class InventoryService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  User? user = AuthService().getcurrentuser();
  Stream<QuerySnapshot> listenInventory() {
    return _firestore
        .collection('restaurants')
        .doc(user!.uid)
        .collection('inventory')
        .snapshots();
  }

  Future<bool> addDish(DishModel dish) async {
    try {
      final docRef = _firestore
          .collection('restaurants')
          .doc(user!.uid)
          .collection('inventory')
          .doc();
      dish.docID = docRef.id;
      dish.restaurantDocID = user!.uid;
      await docRef.set(dish.toMap());
      return true;
    } catch (e) {
      print('Error adding dish: $e');
      return false;
    }
  }

  Future<bool> updateDish(DishModel dish) async {
    try {
      final docRef = _firestore
          .collection('restaurants')
          .doc(user!.uid)
          .collection('inventory')
          .doc(dish.docID);
      await docRef.update(dish.toMap());
      return true;
    } catch (e) {
      print('Error updating dish: $e');
      return false;
    }
  }

  Future<bool> updateStockStatus(String docID, bool inStock) async {
    try {
      final docRef = _firestore
          .collection('restaurants')
          .doc(user!.uid)
          .collection('inventory')
          .doc(docID);
      await docRef.update({'dishInStock': inStock});
      return true;
    } catch (e) {
      print('Error updating stock status: $e');
      return false;
    }
  }
}
