import 'dart:io';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:location/location.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:safesteps/model/alert_model.dart';

final firebaseServiceProvider = Provider<FirebaseService>((ref) {
  return FirebaseService();
});

class FirebaseService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final SupabaseClient _supabase = Supabase.instance.client;

  String get currentUserId => _auth.currentUser?.uid ?? '';

  Future<LocationData> getCurrentLocation() async {
  Location location = Location();
  
  bool serviceEnabled = await location.serviceEnabled();
  if (!serviceEnabled) {
    serviceEnabled = await location.requestService();
    if (!serviceEnabled) {
      throw Exception('Location services are disabled');
    }
  }

  PermissionStatus permission = await location.hasPermission();
  if (permission == PermissionStatus.denied) {
    permission = await location.requestPermission();
    if (permission != PermissionStatus.granted) {
      throw Exception('Location permissions denied');
    }
  }

  return await location.getLocation();
}

  Future<String> uploadAudioFile(String filePath, String uid) async {
    try {
      final file = File(filePath);
      final fileName = 'audio_${DateTime.now().millisecondsSinceEpoch}.mp3';
      final storagePath = '$uid/$fileName';
      const bucketName = 'audios'; // Replace with your Supabase bucket name

      await _supabase.storage.from(bucketName).upload(
        storagePath,
        file,
        fileOptions: const FileOptions(contentType: 'audio/mpeg'),
      );

      final publicUrl =
          _supabase.storage.from(bucketName).getPublicUrl(storagePath);

      return publicUrl;
    } catch (e) {
      print('Error uploading audio to Supabase: $e');
      rethrow;
    }
  }

  Future<void> saveAlert(Alert alert) async {
    try {
      await _firestore
          .collection('emergency_alerts')
          .doc(alert.id)
          .set(alert.toMap());
    } catch (e) {
      print('Error saving alert: $e');
      rethrow;
    }
  }
}
