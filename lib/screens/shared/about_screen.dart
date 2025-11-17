// screens/shared/about_screen.dart
import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: const Padding(
        padding: EdgeInsets.all(16.0),
        child: Text(
          'This app is a rental marketplace MVP. Version 1.0. Developed by Your Company.',
          style: TextStyle(fontSize: 16),
        ),
      ),
    );
  }
}
