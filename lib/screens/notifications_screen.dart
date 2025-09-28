import 'package:flutter/material.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FBE7), // light earthy green
      appBar: AppBar(
        backgroundColor: const Color(0xFF2E7D32), // farmer green
        elevation: 0,
        title: const Text(
          "Notifications",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildNotificationTile(
            icon: Icons.cloud,
            title: "Rain Alert",
            message: "Rain expected in your area tomorrow. Protect your crops 🌧️",
            time: "2h ago",
            color: Colors.blue[100]!,
          ),
          _buildNotificationTile(
            icon: Icons.eco,
            title: "Soil Health Tip",
            message: "Add compost to improve fertility naturally 🌱",
            time: "5h ago",
            color: Colors.green[100]!,
          ),
          _buildNotificationTile(
            icon: Icons.shopping_bag,
            title: "New Market Prices",
            message: "Wheat: ₹2200/quintal, Rice: ₹1800/quintal 📈",
            time: "Yesterday",
            color: Colors.orange[100]!,
          ),
          _buildNotificationTile(
            icon: Icons.local_shipping,
            title: "Order Update",
            message: "Your fertilizer order has been shipped 🚚",
            time: "2 days ago",
            color: Colors.teal[100]!,
          ),
          _buildNotificationTile(
            icon: Icons.bug_report,
            title: "Pest Alert",
            message: "Aphid outbreak reported in your area 🐛",
            time: "3 days ago",
            color: Colors.red[100]!,
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationTile({
    required IconData icon,
    required String title,
    required String message,
    required String time,
    required Color color,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 6,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ListTile(
        leading: CircleAvatar(
          radius: 26,
          backgroundColor: color,
          child: Icon(icon, color: Colors.black87, size: 26),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
            color: Color(0xFF2E7D32),
          ),
        ),
        subtitle: Text(
          message,
          style: const TextStyle(fontSize: 14, color: Colors.black87),
        ),
        trailing: Text(
          time,
          style: const TextStyle(fontSize: 12, color: Colors.grey),
        ),
      ),
    );
  }
}
