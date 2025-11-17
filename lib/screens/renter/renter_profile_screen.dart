// screens/renter/renter_profile_screen.dart
import 'package:flutter/material.dart';
import '../../services/auth_service.dart';
import '../../screens/renter/my_bookings_screen.dart';
import '../../screens/renter/favorites_screen.dart';
import '../../screens/shared/settings_screen.dart';
import '../../widgets/custom_button.dart';

class RenterProfileScreen extends StatefulWidget {
  const RenterProfileScreen({Key? key}) : super(key: key);

  @override
  State<RenterProfileScreen> createState() => _RenterProfileScreenState();
}

class _RenterProfileScreenState extends State<RenterProfileScreen> {
  // Mock user data for MVP
  String _name = 'John Doe';
  String _email = 'john@example.com';
  String _phone = '+254712345678';

  void _goToMyBookings() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const MyBookingsScreen()),
    );
  }

  void _goToFavorites() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const FavoritesScreen()),
    );
  }

  void _goToSettings() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const SettingsScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const SizedBox(height: 16),
            CircleAvatar(
              radius: 50,
              child: Text(_name[0], style: const TextStyle(fontSize: 40)),
            ),
            const SizedBox(height: 16),
            Text(
              _name,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(_email),
            const SizedBox(height: 4),
            Text(_phone),
            const SizedBox(height: 32),
            CustomButton(text: 'My Bookings', onPressed: _goToMyBookings),
            const SizedBox(height: 16),
            CustomButton(text: 'Favorites', onPressed: _goToFavorites),
            const SizedBox(height: 16),
            CustomButton(text: 'Settings', onPressed: _goToSettings),
          ],
        ),
      ),
    );
  }
}
