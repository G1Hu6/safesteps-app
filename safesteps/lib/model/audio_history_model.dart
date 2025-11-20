import 'package:intl/intl.dart';

class HistoryRecord {
  final String id;
  final DateTime timestamp;
  final String audioUrl;
  final String location;
  final String locationImageUrl;
  final String? notes;

  HistoryRecord({
    required this.id,
    required this.timestamp,
    required this.audioUrl,
    required this.location,
    required this.locationImageUrl,
    this.notes,
  });

  factory HistoryRecord.fromMap(Map<String, dynamic> map) {
    return HistoryRecord(
      id: map['id'],
      timestamp: map['timestamp'].toDate(),
      audioUrl: map['audioUrl'],
      location: map['location'],
      locationImageUrl: map['locationImageUrl'],
      notes: map['notes'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'timestamp': timestamp,
      'audioUrl': audioUrl,
      'location': location,
      'locationImageUrl': locationImageUrl,
      'notes': notes,
    };
  }

  String get formattedDate {
    return DateFormat('MMM dd, yyyy - hh:mm a').format(timestamp);
  }
}