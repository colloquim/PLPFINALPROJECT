// services/storage_service.dart
import 'dart:async';

class StorageService {
  // Mock image upload
  static Future<String> uploadImage(String filePath) async {
    await Future.delayed(const Duration(seconds: 2));
    return 'https://via.placeholder.com/400'; // Return mock image URL
  }
}
