class UserModel {
  final String uid;
  final String email;
  final String name;
  final String? profileImageUrl;
  final String? phoneNumber;
  final String role; // 'owner' or 'renter'
  final String? fcmToken; // Push notification token
  final List<String> favorites; // List of house IDs

  UserModel({
    required this.uid,
    required this.email,
    required this.name,
    this.profileImageUrl,
    this.phoneNumber,
    required this.role,
    this.fcmToken,
    this.favorites = const [],
  });

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'email': email,
      'name': name,
      'profileImageUrl': profileImageUrl,
      'phoneNumber': phoneNumber,
      'role': role,
      'fcmToken': fcmToken,
      'favorites': favorites,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      uid: map['uid'] ?? '',
      email: map['email'] ?? '',
      name: map['name'] ?? '',
      profileImageUrl: map['profileImageUrl'],
      phoneNumber: map['phoneNumber'],
      role: map['role'] ?? 'renter',
      fcmToken: map['fcmToken'],
      favorites: List<String>.from(map['favorites'] ?? []),
    );
  }

  UserModel copyWith({
    String? uid,
    String? email,
    String? name,
    String? profileImageUrl,
    String? phoneNumber,
    String? role,
    String? fcmToken,
    List<String>? favorites,
  }) {
    return UserModel(
      uid: uid ?? this.uid,
      email: email ?? this.email,
      name: name ?? this.name,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      role: role ?? this.role,
      fcmToken: fcmToken ?? this.fcmToken,
      favorites: favorites ?? this.favorites,
    );
  }
}
