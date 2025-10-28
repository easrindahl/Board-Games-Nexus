import 'package:flutter/material.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        // leading BackButton will pop the current route and return to the previous page
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
          tooltip: 'Back',
        ),
      ),
      body: const Center(
        child: Text(
          'Settings Page (Placeholder)',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
