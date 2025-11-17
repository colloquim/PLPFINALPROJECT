// services/auth_service.dart
import 'dart:async';

class AuthService {
  // Mock login method
  static Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    await Future.delayed(const Duration(seconds: 2));
    if (email == 'renter@example.com' && password == '123456') {
      return {'success': true, 'role': 'renter', 'userId': 'renter123'};
    } else if (email == 'landlord@example.com' && password == '123456') {
      return {'success': true, 'role': 'landlord', 'userId': 'landlord123'};
    }
    return {'success': false, 'message': 'Invalid email or password'};
  }

  // Mock signup method
  static Future<Map<String, dynamic>> signup({
    required String name,
    required String email,
    required String password,
    required String role, // 'renter' or 'landlord'
  }) async {
    await Future.delayed(const Duration(seconds: 2));
    return {
      'success': true,
      'message': 'Signup successful',
      'userId': 'user123',
    };
  }

  // Mock password reset
  static Future<Map<String, dynamic>> resetPassword({
    required String email,
  }) async {
    await Future.delayed(const Duration(seconds: 2));
    return {'success': true, 'message': 'Password reset link sent to $email'};
  }
}
