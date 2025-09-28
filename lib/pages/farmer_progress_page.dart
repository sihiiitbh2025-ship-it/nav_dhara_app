import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class FarmerProgressPage extends StatelessWidget {
  final String uid;
  const FarmerProgressPage({super.key, required this.uid});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Farmer Progress"),
        backgroundColor: const Color(0xFF4CAF50),
      ),
      body: StreamBuilder<DocumentSnapshot>(
        stream: FirebaseFirestore.instance
            .collection('farmers')
            .doc(uid)
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final data = snapshot.data!.data() as Map<String, dynamic>;

          double progress = (data['progress'] ?? 0.0).toDouble();
          int rewards = (data['rewards'] ?? 0);
          int contributions = (data['contributions'] ?? 0);
          int cropsPlanted = (data['cropsPlanted'] ?? 0);

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("Overall Progress",
                    style:
                    TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                LinearProgressIndicator(
                  value: progress,
                  minHeight: 20,
                  backgroundColor: Colors.grey[300],
                  color: const Color(0xFF4CAF50),
                ),
                const SizedBox(height: 8),
                Text("${(progress * 100).toStringAsFixed(0)}% completed",
                    style: const TextStyle(fontSize: 16)),
                const SizedBox(height: 20),
                _buildStatCard("Rewards", rewards.toString(), Icons.card_giftcard),
                _buildStatCard(
                    "Contributions", contributions.toString(), Icons.thumb_up),
                _buildStatCard("Crops Planted", cropsPlanted.toString(), Icons.eco),
                const SizedBox(height: 20),
                const Text("Leaderboard",
                    style:
                    TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                StreamBuilder<QuerySnapshot>(
                  stream: FirebaseFirestore.instance
                      .collection('leaderboard')
                      .orderBy('progress', descending: true)
                      .limit(10)
                      .snapshots(),
                  builder: (context, snapshot) {
                    if (!snapshot.hasData) {
                      return const CircularProgressIndicator();
                    }
                    final leaders = snapshot.data!.docs;
                    return ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: leaders.length,
                      itemBuilder: (context, index) {
                        final leader = leaders[index].data() as Map<String, dynamic>;
                        return ListTile(
                          leading: Text("${index + 1}"),
                          title: Text(leader['name'] ?? "Unknown"),
                          trailing: Text(
                              "${((leader['progress'] ?? 0.0) * 100).toStringAsFixed(0)}%"),
                        );
                      },
                    );
                  },
                )
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      elevation: 4,
      child: ListTile(
        leading: Icon(icon, color: const Color(0xFF4CAF50), size: 36),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        trailing: Text(value, style: const TextStyle(fontSize: 18)),
      ),
    );
  }
}
