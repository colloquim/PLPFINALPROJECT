// screens/models/user.dart
class User {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String role; // 'renter' or 'landlord'
  final String profileImage; // optional, URL or local path

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.role,
    this.profileImage = '',
  });

  // Convert User object to Map (for database/API)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'role': role,
      'profileImage': profileImage,
    };
  }

  // Create User object from Map (from database/API)
  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      email: map['email'] ?? '',
      phone: map['phone'] ?? '',
      role: map['role'] ?? 'renter',
      profileImage: map['profileImage'] ?? '',
    );
  }
}
