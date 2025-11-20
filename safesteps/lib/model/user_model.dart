class UserModel {
  final String userId;
  final String username;
  final String email;
  final String? profileImageUrl;
  final String emergencyContact;
  final String? fcmToken; // For push notifications
  final DateTime createdAt;

  UserModel({
    required this.userId,
    required this.username,
    required this.email,
    this.profileImageUrl,
    required this.emergencyContact,
    this.fcmToken,
    required this.createdAt,
  });

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      userId: map['userId'] ?? '',
      username: map['username'] ?? '',
      email: map['email'] ?? '',
      profileImageUrl: map['profileImageUrl'],
      emergencyContact: map['emergencyContact'] ?? '',
      fcmToken: map['fcmToken'],
      createdAt: map['createdAt']?.toDate() ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'username': username,
      'email': email,
      'profileImageUrl': profileImageUrl,
      'emergencyContact': emergencyContact,
      'fcmToken': fcmToken,
      'createdAt': createdAt,
    };
  }

  UserModel copyWith({
    String? username,
    String? email,
    String? profileImageUrl,
    String? emergencyContact,
    String? fcmToken,
  }) {
    return UserModel(
      userId: userId,
      username: username ?? this.username,
      email: email ?? this.email,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      emergencyContact: emergencyContact ?? this.emergencyContact,
      fcmToken: fcmToken ?? this.fcmToken,
      createdAt: createdAt,
    );
  }
}