import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:safesteps/model/user_model.dart';
 
final userControllerProvider = Provider<UserController>((ref) {
  return UserController(FirebaseAuth.instance,FirebaseFirestore.instance);
});

class UserController {
  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;

  UserController( FirebaseAuth auth,  FirebaseFirestore firestore) : _auth = auth, _firestore = firestore;


  Future<UserModel?> getCurrentUser() async {
    final user = _auth.currentUser;
    if (user == null) return null;

    final doc = await _firestore.collection('users').doc(user.uid).get();
    if (!doc.exists) return null;

    return UserModel.fromMap(doc.data()!);
  }

  Stream<UserModel> getUserData(String uid) {
    return _firestore.collection('users').doc(uid).snapshots().map(
        (event) => UserModel.fromMap(event.data() as Map<String, dynamic>));
  }

  Future<UserModel> createUser({
    required String username,
    required String email,
    required String emergencyContact,
    String? profileImageUrl,
  }) async {
    try {
      final user = _auth.currentUser;
      if (user == null) throw Exception('User not authenticated');  

      // Get FCM token for push notifications
      const fcmToken = "";

      final userModel = UserModel(
        userId: user.uid,
        username: username,
        email: email,
        profileImageUrl: profileImageUrl,
        emergencyContact: emergencyContact,
        fcmToken: fcmToken,
        createdAt: DateTime.now(),
      );

      // Save to Firestore
      await _firestore
          .collection('users')
          .doc(user.uid)
          .set(userModel.toMap());
      log("USER : $userModel");
      return userModel;
    } catch (e) {
      print('Error creating user: $e');
      rethrow;
    }
  }

  Future<void> updateUser({
    String? username,
    String? emergencyContact,
    String? profileImageUrl,
  }) async {
    try {
      final user = _auth.currentUser;
      if (user == null) throw Exception('User not authenticated');

      final currentUser = await getCurrentUser();
      if (currentUser == null) throw Exception('User not found');

      // Upload new profile image if provided

      final updatedUser = currentUser.copyWith(
        username: username,
        emergencyContact: emergencyContact,
        profileImageUrl: profileImageUrl,
      
      );

      await _firestore
          .collection('users')
          .doc(user.uid)
          .update(updatedUser.toMap());
    } catch (e) {
      print('Error updating user: $e');
      rethrow;
    }
  }

  Future<List<UserModel>> getAllUsers() async {
    try {
      final snapshot = await _firestore.collection('users').get();
      return snapshot.docs
          .map((doc) => UserModel.fromMap(doc.data()))
          .toList();
    } catch (e) {
      print('Error getting all users: $e');
      rethrow;
    }
  }

  Future<void> deleteUser() async {
    try {
      final user = _auth.currentUser;
      if (user == null) throw Exception('User not authenticated');

     

      // Delete user document
      await _firestore.collection('users').doc(user.uid).delete();

      // Delete auth user
      await user.delete();
    } catch (e) {
      print('Error deleting user: $e');
      rethrow;
    }
  }
}