import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:safesteps/model/audio_history_model.dart';

final historyControllerProvider = Provider<HistoryController>((ref) {
  return HistoryController(FirebaseFirestore.instance);
});

class HistoryController {
  final FirebaseFirestore _firestore;

  HistoryController(FirebaseFirestore firestore) : _firestore = firestore;

  Future<List<HistoryRecord>> getHistoryRecords(String userId) async {
    try {
      final snapshot = await _firestore
          .collection('emergency_alerts')
          .where('userId', isEqualTo: userId)
          .get();

// Then sort locally
      final records = snapshot.docs
          .map((doc) => HistoryRecord.fromMap(doc.data()))
          .toList()
        ..sort((a, b) => b.timestamp.compareTo(a.timestamp));
      return records;
    } catch (e) {
      print('Error getting history records: $e');
      rethrow;
    }
  }

  Future<void> deleteHistoryRecord(String recordId) async {
    try {
      // Delete audio file from storage
      //await _storage.ref().child('emergency_audio/$recordId.mp3').delete();

      // Delete record from firestore
      await _firestore.collection('emergency_alerts').doc(recordId).delete();
    } catch (e) {
      print('Error deleting history record: $e');
      rethrow;
    }
  }

  Future<void> updateRecordNotes(String recordId, String notes) async {
    try {
      await _firestore
          .collection('emergency_alerts')
          .doc(recordId)
          .update({'notes': notes});
    } catch (e) {
      print('Error updating record notes: $e');
      rethrow;
    }
  }
}
