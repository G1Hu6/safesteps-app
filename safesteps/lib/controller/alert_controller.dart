import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:safesteps/model/alert_model.dart';
import 'package:safesteps/services/alert_firebase_service.dart';
import 'package:safesteps/services/audio_service.dart';

final alertControllerProvider = Provider<AlertController>((ref) {
  return AlertController(ref.read(audioServiceProvider), ref.read(firebaseServiceProvider));
});

class AlertController {
  final AudioService _audioService;
  final FirebaseService _firebaseService;

  AlertController(
    this._audioService,
    this._firebaseService,
  );

  Future<void> triggerEmergencyAlert() async {
    try {
      // 1. Start recording audio
      await _audioService.startRecording();

      // 2. Get current location
      final position = await _firebaseService.getCurrentLocation();

      // 3. Create alert record
      final alert = Alert(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        userId: _firebaseService.currentUserId,
        timestamp: DateTime.now(),
        location: '${position.latitude},${position.longitude}',
        audioUrl: '',
        isActive: true,
      );

      // 4. Send push notification to all users
      // await _notificationService.sendEmergencyAlert(
      //   title: 'Emergency Alert!',
      //   body: 'A user needs help at $location',
      //   payload: alert.toMap(),
      // );

      // 5. Wait for 1 minute of recording
      await Future.delayed(const Duration(minutes: 1));

      // 6. Stop recording and get file path
      final audioPath = await _audioService.stopRecording();

      // 7. Upload audio to Firebase Storage
      final audioUrl = await _firebaseService.uploadAudioFile(
          audioPath, FirebaseAuth.instance.currentUser!.uid);

      // 8. Update alert with audio URL
      final updatedAlert = alert.copyWith(audioUrl: audioUrl);
      await _firebaseService.saveAlert(updatedAlert);

      // 9. Notify user that alert was processed
      // await _notificationService.showLocalNotification(
      //   title: 'Alert Processed',
      //   body: 'Your emergency alert has been recorded and shared',
      // );
    } catch (e) {
      print('Error in triggerEmergencyAlert: $e');
      rethrow;
    }
  }
}
