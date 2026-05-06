import 'package:flutter/material.dart';
import 'package:nile_store/main.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Settings"),
      ),

      body: ListView(
        children: [

          /// 🌙 Dark Mode
          SwitchListTile(
            title: const Text("Dark Mode"),
            value: isDarkMode.value,
            onChanged: (value) {
              isDarkMode.value = value;
            },
          ),

        ],
      ),
    );
  }
}