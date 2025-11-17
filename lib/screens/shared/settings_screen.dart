// screens/shared/settings_screen.dart
import 'package:flutter/material.dart';
import '../../widgets/custom_button.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  void _logout(BuildContext context) {
    // For MVP, just pop to root
    Navigator.of(context).popUntil((route) => route.isFirst);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            CustomButton(text: 'Account Settings', onPressed: () {}),
            const SizedBox(height: 16),
            CustomButton(text: 'Notifications', onPressed: () {}),
            const SizedBox(height: 16),
            CustomButton(text: 'Privacy', onPressed: () {}),
            const SizedBox(height: 16),
            CustomButton(text: 'Logout', onPressed: () => _logout(context)),
          ],
        ),
      ),
    );
  }
}
