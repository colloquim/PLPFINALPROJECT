// screens/landlord/landlord_profile_screen.dart
import 'package:flutter/material.dart';
import '../../widgets/custom_button.dart';
import '../../services/database_service.dart';

class LandlordProfileScreen extends StatefulWidget {
  const LandlordProfileScreen({Key? key}) : super(key: key);

  @override
  State<LandlordProfileScreen> createState() => _LandlordProfileScreenState();
}

class _LandlordProfileScreenState extends State<LandlordProfileScreen> {
  bool _isLoading = true;
  Map<String, String> _profileData = {};

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  void _loadProfile() async {
    final data = await DatabaseService.getLandlordProfile();
    setState(() {
      _profileData = data;
      _isLoading = false;
    });
  }

  void _logout() {
    // Clear user session / token here
    Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
  }

  void _editProfile() {
    // Navigate to EditProfileScreen (optional for MVP)
    // Navigator.pushNamed(context, AppRoutes.editProfile);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 50,
                    child: Text(
                      _profileData['name']![0],
                      style: const TextStyle(fontSize: 40),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    _profileData['name'] ?? '',
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(_profileData['email'] ?? ''),
                  const SizedBox(height: 8),
                  Text(_profileData['phone'] ?? ''),
                  const SizedBox(height: 32),
                  CustomButton(text: 'Edit Profile', onPressed: _editProfile),
                  const SizedBox(height: 16),
                  CustomButton(text: 'Logout', onPressed: _logout),
                ],
              ),
            ),
    );
  }
}
