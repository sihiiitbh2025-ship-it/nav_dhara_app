import 'package:flutter/material.dart';

class HydroponicsPage extends StatelessWidget {
  const HydroponicsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.teal.shade50,
      appBar: AppBar(
        backgroundColor: Colors.teal,
        title: const Text(
          "Hydroponics & Aeroponics",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 6,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Title Card
              Card(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20)),
                elevation: 5,
                color: Colors.teal.shade100,
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: const [
                      Text(
                        "🌱 Hydroponics & Aeroponics",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.teal,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 10),
                      Text(
                        "Growing crops without soil using nutrient-rich water (Hydroponics) "
                            "or nutrient mist (Aeroponics). Enables year-round farming, "
                            "especially in urban or indoor setups with high yield in small spaces.",
                        style: TextStyle(fontSize: 16, color: Colors.black87),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Image Section
              Text("📸 Images", style: sectionTitleStyle),
              const SizedBox(height: 10),
              SizedBox(
                height: 180,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    buildImageCard("assets/images/hydro1.jpg"),
                    buildImageCard("assets/images/hydro2.jpg"),
                    buildImageCard("assets/images/aero1.jpg"),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Video Section
              Text("🎥 Videos", style: sectionTitleStyle),
              const SizedBox(height: 10),
              Column(
                children: [
                  buildVideoCard("https://www.youtube.com/watch?v=9Xc2Rz0v8wA"),
                  buildVideoCard("https://www.youtube.com/watch?v=2G4jBkdbE6Q"),
                ],
              ),
              const SizedBox(height: 20),

              // Documentation Section
              Text("📑 Documentation", style: sectionTitleStyle),
              const SizedBox(height: 10),
              buildDocCard("Hydroponics Guide",
                  "Step-by-step guide on setting up hydroponic farms."),
              buildDocCard("Aeroponics Handbook",
                  "Best practices for aeroponic systems in urban areas."),
              buildDocCard("Nutrient Solutions",
                  "Learn about the ideal nutrient mixes for plants."),
            ],
          ),
        ),
      ),
    );
  }

  static const sectionTitleStyle = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
    color: Colors.teal,
  );

  // Helper: Image Card
  Widget buildImageCard(String path) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 4,
      margin: const EdgeInsets.only(right: 12),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Image.asset(
          path,
          width: 220,
          height: 180,
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  // Helper: Video Card (placeholder, can embed later with youtube_player_flutter)
  Widget buildVideoCard(String url) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 4,
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: const Icon(Icons.play_circle_fill, color: Colors.red, size: 40),
        title: Text("Watch Video"),
        subtitle: Text(url),
        onTap: () {
          // Later you can add Youtube player integration
        },
      ),
    );
  }

  // Helper: Documentation Card
  Widget buildDocCard(String title, String desc) {
    return Card(
      color: Colors.teal.shade50,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 3,
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: const Icon(Icons.description, color: Colors.teal, size: 32),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(desc),
        onTap: () {
          // You can open PDF/docs here later
        },
      ),
    );
  }
}
