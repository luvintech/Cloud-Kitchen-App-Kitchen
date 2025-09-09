import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_kitchen_app/models/owner_info_model.dart';
import 'package:cloud_kitchen_app/services/auth_service.dart';
import 'package:intl/intl.dart';

class OwnerInfoService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<bool> saveOwnerInfo(OwnerInfoModel ownerInfo) async {
    try {
      final docRef = _firestore
          .collection('owners')
          .doc(AuthService().getcurrentuser()!.uid);
      ownerInfo.docId = docRef.id;
      ownerInfo.ownerId = await generateID();
      await docRef.set(ownerInfo.toMap());
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<String> getOwnerId() async {
    try {
      final user = AuthService().getcurrentuser();
      final doc = await _firestore.collection('owners').doc(user!.uid).get();
      if (doc.exists) {
        final data = doc.data();
        return data?['ownerId'] ?? '';
      } else {
        return '';
      }
    } catch (e) {
      return '';
    }
  }

  Stream<DocumentSnapshot<Map<String, dynamic>>> getOwnerInfoStream() {
    final user = AuthService().getcurrentuser();
    return _firestore.collection('owners').doc(user!.uid).snapshots();
  }

  Stream<DocumentSnapshot<Map<String, dynamic>>> getRestaurantInfoStream() {
    final user = AuthService().getcurrentuser();
    return _firestore.collection('restaurants').doc(user!.uid).snapshots();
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
        count = doc.data()!['owners'] ?? 1;
        transactionID = 'ONR${NumberFormat("000000").format(count)}';

        transaction.update(tnxIDRef, {'owners': (count + 1)});
        print("Generated ID: $transactionID");
        return transactionID;
      });
    } catch (err) {
      print('Error in generating id: $err');

      return null;
    }
  }
}
