import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:record/record.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

final audioServiceProvider = Provider<AudioService>((ref) {
  return AudioService();
});

class AudioService {
  final AudioRecorder _audioRecorder = AudioRecorder();
  String? _currentFilePath;

  Future<void> startRecording() async {
    try {
      if (!await _checkPermissions()) {
        throw Exception('Permissions not granted');
      }

      // Get application documents directory
      final directory = await getApplicationDocumentsDirectory();
      final audioDir = Directory('${directory.path}/audio');

      // Create directory if it doesn't exist
      if (!await audioDir.exists()) {
        await audioDir.create(recursive: true);
      }

      // Generate file path
      final timestamp = DateTime.now().millisecondsSinceEpoch;
      _currentFilePath = '${audioDir.path}/$timestamp.mp3';

      // Start recording
      await _audioRecorder.start(
        const RecordConfig(),
        path: _currentFilePath!,
      );
    } catch (e) {
      print('Error starting recording: $e');
      rethrow;
    }
  }

  Future<String> stopRecording() async {
    try {
      if (_currentFilePath == null) {
        throw Exception('No recording in progress');
      }

      await _audioRecorder.stop();

      // Verify file exists
      final file = File(_currentFilePath!);
      if (!await file.exists()) {
        throw Exception('Recorded file not found');
      }

      final path = _currentFilePath!;
      _currentFilePath = null;
      return path;
    } catch (e) {
      print('Error stopping recording: $e');
      rethrow;
    }
  }

  Future<bool> _checkPermissions() async {
    final status = await Permission.microphone.request();
    return status.isGranted;
  }
}
