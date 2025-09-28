import 'package:flutter/material.dart';

class SettingsPage extends StatelessWidget {
  final String language;
  final List<String> badges;
  final Function(String) onLanguageChange;

  const SettingsPage({
    required this.language,
    required this.badges,
    required this.onLanguageChange,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text("⚙️ Settings", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 20),

        Text("Language: $language"),
        ElevatedButton(
          onPressed: () => onLanguageChange(language == "English" ? "Hindi" : "English"),
          child: const Text("Toggle Language"),
        ),

        const SizedBox(height: 20),
        Text("🏅 Your Badges: ${badges.isEmpty ? "No badges yet" : badges.join(", ")}"),
      ],
    );
  }
}
