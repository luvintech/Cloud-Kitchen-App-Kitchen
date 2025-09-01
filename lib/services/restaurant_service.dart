import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_kitchen_app/models/restaurant_model.dart';
import 'package:cloud_kitchen_app/services/auth_service.dart';
import 'package:cloud_kitchen_app/services/owner_info_service.dart';
import 'package:intl/intl.dart';

class RestaurantService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<bool> saveRestaurantInfo(RestaurantModel restaurant) async {
    try {
      final user = AuthService().getcurrentuser();
      if (user == null) {
        print('Error: No authenticated user found');
        return false;
      }
      
      final docRef = _firestore
          .collection('restaurants')
          .doc(user.uid);
      restaurant.docId = docRef.id;
      restaurant.restaurantID = await generateID();
      restaurant.ownerId = await OwnerInfoService().getOwnerId();
      await docRef.set(restaurant.toMap());
      return true;
    } catch (e) {
      print('Error saving restaurant info: $e');
      return false;
    }
  }

  Future<String?> generateID() async {
    try {
      var tnxIDRef = _firestore.collection('app_data').doc('counters');

      return await _firestore.runTransaction((transaction) async {
        DocumentSnapshot<Map<String, dynamic>> doc =
            await transaction.get(tnxIDRef);
        if (!doc.exists) {
          return null;
        }
        int count = 0;
        String? transactionID;
        count = doc.data()!['restaurants'] ?? 1;
        transactionID = 'RST${NumberFormat("000000").format(count)}';

        transaction.update(tnxIDRef, {'restaurants': (count + 1)});
        print("Generated ID: $transactionID");
        return transactionID;
      });
    } catch (err) {
      print('Error in generating id: $err');

      return null;
    }
  }
}
