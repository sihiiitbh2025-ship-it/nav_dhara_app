import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:async';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> with TickerProviderStateMixin {
  String userName = "Farmer";
  String userRole = "Progressive Farmer";
  String userPhone = "9876543210";

  int crops = 0;
  int yieldPercent = 0;
  double earnings = 0;

  final List<Map<String, dynamic>> badges = [
    {"title": "Top Farmer", "icon": Icons.emoji_events, "progress": 1.0},
    {"title": "Organic Grower", "icon": Icons.eco, "progress": 0.7},
    {"title": "Market Leader", "icon": Icons.shopping_cart, "progress": 0.5},
    {"title": "Expert Planter", "icon": Icons.local_florist, "progress": 0.9},
  ];

  final List<Map<String, dynamic>> farms = [
    {"name": "Green Fields", "crop": "Wheat", "growth": 0.8},
    {"name": "Sunny Farm", "crop": "Rice", "growth": 0.6},
    {"name": "Eco Farm", "crop": "Vegetables", "growth": 0.4},
    {"name": "River Side", "crop": "Corn", "growth": 0.5},
  ];

  @override
  void initState() {
    super.initState();
    _loadUserProfile();
    _startAnimatedCounters();
  }

  Future<void> _loadUserProfile() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      userName = prefs.getString("userName") ?? userName;
      userRole = prefs.getString("userRole") ?? userRole;
      userPhone = prefs.getString("userPhone") ?? userPhone;
    });
  }

  Future<void> _saveUserProfile(String name, String role, String phone) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("userName", name);
    await prefs.setString("userRole", role);
    await prefs.setString("userPhone", phone);
    setState(() {
      userName = name;
      userRole = role;
      userPhone = phone;
    });
  }

  void _startAnimatedCounters() {
    Timer.periodic(const Duration(milliseconds: 20), (timer) {
      setState(() {
        if (crops < 120) crops += 2;
        if (yieldPercent < 75) yieldPercent += 1;
        if (earnings < 120000) earnings += 2000;
      });
      if (crops >= 120 && yieldPercent >= 75 && earnings >= 120000) timer.cancel();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.only(top: 60, bottom: 20),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF2E7D32), Color(0xFF66BB6A)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                children: [
                  // Profile Avatar with edit overlay
                  Stack(
                    children: [
                      CircleAvatar(
                        radius: 60,
                        backgroundColor: Colors.white,
                        child: CircleAvatar(
                          radius: 56,
                          backgroundImage: AssetImage("assets/images/anshuman.jpg"),
                        ),
                      ),
                      Positioned(
                        bottom: 0,
                        right: 4,
                        child: Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.green[700],
                            boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 4)],
                          ),
                          child: IconButton(
                            icon: const Icon(Icons.edit, color: Colors.white, size: 20),
                            onPressed: () => _openEditProfileDialog(),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(userName,
                      style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          shadows: [Shadow(color: Colors.black54, offset: Offset(0, 2), blurRadius: 4)])),
                  Text(userRole,
                      style: const TextStyle(
                          fontSize: 16,
                          color: Colors.white70,
                          shadows: [Shadow(color: Colors.black54, offset: Offset(0, 1), blurRadius: 2)])),
                  const SizedBox(height: 20),

                  // Stats
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _circularStat("Crops", crops, 150, Colors.orange),
                      _circularStat("Yield", yieldPercent, 100, Colors.green),
                      _circularStat("Earnings", (earnings / 1000).toInt(), 200, Colors.blue),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Achievements / Badges
            _sectionTitle("🏅 Achievements"),
            SizedBox(
              height: 120,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: badges.length,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemBuilder: (context, index) {
                  final badge = badges[index];
                  return _badgeCard(badge["title"], badge["icon"], badge["progress"]);
                },
              ),
            ),

            const SizedBox(height: 20),

            // Farms
            _sectionTitle("🌾 Your Farms"),
            SizedBox(
              height: 150,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: farms.length,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemBuilder: (context, index) {
                  final farm = farms[index];
                  return _farmCard(farm["name"], farm["crop"], farm["growth"]);
                },
              ),
            ),

            const SizedBox(height: 30),

            // Settings & Accounts
            _sectionTitle("⚙️ Account & Settings"),
            _settingsTile(Icons.key, "Account", "Security & login options"),
            _settingsTile(Icons.location_on, "Location", "Manage farm locations"),
            _settingsTile(Icons.lock, "Privacy", "Manage privacy settings"),
            _settingsTile(Icons.notifications, "Notifications", "Messages & updates"),
            _settingsTile(Icons.help, "Help", "FAQ & Support"),
            _settingsTile(Icons.info, "About Us", "App version & details"),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87)),
      ),
    );
  }

  Widget _settingsTile(IconData icon, String title, String subtitle) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.green[100],
          child: Icon(icon, color: Colors.green[700]),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(subtitle, style: const TextStyle(fontSize: 13, color: Colors.black54)),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
        onTap: () {},
      ),
    );
  }

  void _openEditProfileDialog() {
    final nameController = TextEditingController(text: userName);
    final roleController = TextEditingController(text: userRole);
    final phoneController = TextEditingController(text: userPhone);

    showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: const Text("Edit Profile"),
            content: SingleChildScrollView(
              child: Column(
                children: [
                  TextField(controller: nameController, decoration: const InputDecoration(labelText: "Name")),
                  const SizedBox(height: 12),
                  TextField(controller: roleController, decoration: const InputDecoration(labelText: "Role")),
                  const SizedBox(height: 12),
                  TextField(controller: phoneController, decoration: const InputDecoration(labelText: "Phone")),
                ],
              ),
            ),
            actions: [
              TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
              ElevatedButton(
                  onPressed: () {
                    _saveUserProfile(nameController.text, roleController.text, phoneController.text);
                    Navigator.pop(context);
                  },
                  child: const Text("Save"))
            ],
          );
        });
  }

  Widget _circularStat(String title, int value, double max, Color color) {
    double percent = (value / max).clamp(0, 1);
    return Column(
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            SizedBox(
              width: 80,
              height: 80,
              child: CircularProgressIndicator(
                value: percent,
                strokeWidth: 8,
                color: color,
                backgroundColor: color.withOpacity(0.2),
              ),
            ),
            Text(value.toString(), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          ],
        ),
        const SizedBox(height: 8),
        Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
      ],
    );
  }

  Widget _badgeCard(String title, IconData icon, double progress) {
    return Container(
      width: 100,
      margin: const EdgeInsets.only(right: 12),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [Colors.white, Colors.green[50]!]),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 3))],
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: Colors.green[700], size: 32),
          const SizedBox(height: 8),
          Text(title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.black87)),
          const SizedBox(height: 6),
          LinearProgressIndicator(value: progress, color: Colors.green[700], backgroundColor: Colors.green[200]),
        ],
      ),
    );
  }

  Widget _farmCard(String name, String crop, double growth) {
    return Container(
      width: 160,
      margin: const EdgeInsets.only(right: 12),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [Colors.yellow[100]!, Colors.yellow[50]!]),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 3))],
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.black87)),
          const SizedBox(height: 6),
          Text("Crop: $crop", style: const TextStyle(fontSize: 14, color: Colors.black87)),
          const SizedBox(height: 8),
          LinearProgressIndicator(value: growth, color: Colors.green[700], backgroundColor: Colors.yellow[200]),
        ],
      ),
    );
  }
}
