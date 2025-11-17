// screens/shared/help_screen.dart
import 'package:flutter/material.dart';

class HelpScreen extends StatelessWidget {
  const HelpScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Help')),
      body: const Padding(
        padding: EdgeInsets.all(16.0),
        child: Text(
          'For help, contact support@example.com or call +254712345678.',
          style: TextStyle(fontSize: 16),
        ),
      ),
    );
  }
}
