class Alert {
  final String id;
  final String userId;
  final DateTime timestamp;
  final String location;
  final String audioUrl;
  final bool isActive;

  Alert({
    required this.id,
    required this.userId,
    required this.timestamp,
    required this.location,
    required this.audioUrl,
    required this.isActive,
  });

  factory Alert.fromMap(Map<String, dynamic> map) {
    return Alert(
      id: map['id'],
      userId: map['userId'],
      timestamp: map['timestamp'].toDate(),
      location: map['location'],
      audioUrl: map['audioUrl'],
      isActive: map['isActive'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'timestamp': timestamp,
      'location': location,
      'audioUrl': audioUrl,
      'isActive': isActive,
    };
  }

  Alert copyWith({
    String? id,
    String? userId,
    DateTime? timestamp,
    String? location,
    String? audioUrl,
    bool? isActive,
  }) {
    return Alert(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      timestamp: timestamp ?? this.timestamp,
      location: location ?? this.location,
      audioUrl: audioUrl ?? this.audioUrl,
      isActive: isActive ?? this.isActive,
    );
  }
}
