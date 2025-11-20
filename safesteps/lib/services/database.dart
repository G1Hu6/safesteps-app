import 'package:cloud_firestore/cloud_firestore.dart';

class DatabaseService {
  Future addUser(String userId, Map<String, dynamic> userInfo) async {
    return FirebaseFirestore.instance
        .collection('User')
        .doc(userId)
        .set(userInfo);
  }
}
