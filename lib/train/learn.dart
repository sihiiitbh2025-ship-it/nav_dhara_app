import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:my_business_app/train/video.dart';

class LearnPage extends StatelessWidget {
  const LearnPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text("🎬 Short Tutorials",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF4CAF50))),
        const SizedBox(height: 10),
        _buildVideoCard(context, "Drip Irrigation Basics", "assets/videos/drip.mp4"),
        _buildVideoCard(context, "Hydroponics Intro", "assets/videos/hydroponics.mp4"),
        _buildVideoCard(context, "Vertical Farming Tips", "assets/videos/vertical.mp4"),

        const SizedBox(height: 20),
        const Text("💡 Quick Tips",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black87)),
        _buildQuickTipCard("Check soil moisture before irrigation", context),
        _buildQuickTipCard("Use organic fertilizer weekly", context),

        const SizedBox(height: 20),
        const Text("🛠 Modern Tools Access",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF4CAF50))),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          childAspectRatio: 1.2,
          children: [
            _buildListCard(FontAwesomeIcons.tractor, "Book Machinery Demo", "Try modern tools"),
            _buildListCard(FontAwesomeIcons.helicopter, "Drone Spraying", "Connect with service providers"),
            _buildListCard(Icons.sensors, "Soil Sensors", "Monitor soil health"),
            _buildListCard(Icons.water, "Irrigation Setup", "Set up drip or sprinklers"),
          ],
        ),
      ],
    );
  }

  Widget _buildVideoCard(BuildContext context, String title, String videoPath) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        leading: const Icon(Icons.play_circle_fill, color: Colors.red, size: 40),
        title: Text(title),
        subtitle: const Text("Tap to watch"),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => VideoPlayerPage(videoPath: videoPath, title: title)),
          );
        },
      ),
    );
  }

  Widget _buildQuickTipCard(String tip, BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: ListTile(
        leading: const Icon(Icons.lightbulb, color: Colors.amber),
        title: Text(tip),
        trailing: IconButton(
          icon: const Icon(Icons.check, color: Colors.green),
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("Marked as seen ✅")),
            );
          },
        ),
      ),
    );
  }

  Widget _buildListCard(IconData icon, String title, String subtitle) {
    return Card(
      margin: const EdgeInsets.all(8),
      child: ListTile(
        leading: Icon(icon, color: const Color(0xFF4CAF50), size: 40),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
      ),
    );
  }
}

Widget? _buildNewsCard(var image,String headlines,String desc){
  return Card(
    margin: EdgeInsets.all(8),
    child: SizedBox(
      width: double.infinity,
      height: 200,
      child: Stack(
        children: [
        ],
      ),
    ),
  );
}
