import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_kitchen_app/models/user_model.dart';

class UserService {
  FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<List<UserData>> getAllUsers() async {
    List<UserData> users = [];
    try {
      QuerySnapshot snapshot = await _firestore.collection('users').get();
      for (var doc in snapshot.docs) {
        users.add(UserData.fromMap(doc.data() as Map<String, dynamic>, doc.id));
      }
    } catch (e) {
      print("Error fetching users: $e");
    }
    return users;
  }
}
