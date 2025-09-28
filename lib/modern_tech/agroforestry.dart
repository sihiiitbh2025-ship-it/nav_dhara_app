import 'package:flutter/material.dart';

class AgroforestryPage extends StatelessWidget {
  const AgroforestryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.brown.shade50,
      appBar: AppBar(
        backgroundColor: Colors.brown,
        title: const Text(
          "Agroforestry",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 6,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Banner with overlay + semi-transparent text box
            Stack(
              children: [
                Image.asset(
                  "assets/images/agro_banner.jpg",
                  height: 200,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                Container(
                  height: 200,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.black.withOpacity(0.4),
                        Colors.transparent
                      ],
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                    ),
                  ),
                ),
                Positioned(
                  bottom: 20,
                  left: 20,
                  child: Container(
                    padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.6),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text(
                      "🌳 Agroforestry",
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Info Cards
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                children: [
                  buildInfoCard(Icons.eco, "Integration",
                      "Combines trees, crops, and livestock on the same land."),
                  buildInfoCard(Icons.grass, "Soil Fertility",
                      "Improves soil fertility and reduces erosion."),
                  buildInfoCard(Icons.attach_money, "Farmer Income",
                      "Diversifies income sources for farmers."),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Image Carousel
            const Text("📸 Images",
                style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.brown)),
            const SizedBox(height: 10),
            SizedBox(
              height: 180,
              child: PageView(
                controller: PageController(viewportFraction: 0.85),
                children: [
                  buildImageCard("assets/images/agro1.jpg"),
                  buildImageCard("assets/images/agro2.jpg"),
                  buildImageCard("assets/images/agro3.jpg"),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Videos Section
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text("🎥 Videos",
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.brown)),
              ),
            ),
            const SizedBox(height: 10),
            buildVideoCard("Agroforestry Basics",
                "https://www.youtube.com/watch?v=J3n8wJ-YrZQ"),
            buildVideoCard("Benefits of Agroforestry",
                "https://www.youtube.com/watch?v=ZVj7Z6Z0OxI"),
            const SizedBox(height: 20),

            // Documentation Timeline
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text("📑 Documentation",
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.brown)),
              ),
            ),
            const SizedBox(height: 10),
            buildTimelineDoc("Concept of Agroforestry",
                "Understanding integration of trees, crops & livestock."),
            buildTimelineDoc("Environmental Benefits",
                "Enhances biodiversity, reduces erosion, improves soil."),
            buildTimelineDoc("Economic Aspects",
                "Increases farmer resilience with diversified income."),
          ],
        ),
      ),
    );
  }

  // Helper: Info Card
  static Widget buildInfoCard(IconData icon, String title, String desc) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 4,
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(icon, size: 40, color: Colors.brown),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
            color: Colors.black, // ✅ Dark text for readability
          ),
        ),
        subtitle: Text(
          desc,
          style: const TextStyle(color: Colors.black87),
        ),
      ),
    );
  }

  // Helper: Image Card for carousel
  static Widget buildImageCard(String path) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 5,
      margin: const EdgeInsets.symmetric(horizontal: 8),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Image.asset(
          path,
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  // Helper: Video Card
  static Widget buildVideoCard(String title, String url) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 3,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: ListTile(
        leading:
        const Icon(Icons.play_circle_fill, color: Colors.red, size: 40),
        title: Text(title,
            style: const TextStyle(
                fontWeight: FontWeight.bold, color: Colors.black)),
        subtitle: Text(url, style: const TextStyle(color: Colors.black87)),
        onTap: () {
          // Integrate youtube_player_flutter here later
        },
      ),
    );
  }

  // Helper: Timeline-style Documentation
  static Widget buildTimelineDoc(String title, String desc) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              const Icon(Icons.circle, size: 14, color: Colors.brown),
              Container(
                width: 2,
                height: 50,
                color: Colors.brown.shade300,
              )
            ],
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Card(
              shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: Colors.black)),
                    const SizedBox(height: 6),
                    Text(desc,
                        style: const TextStyle(
                            fontSize: 14, color: Colors.black87)),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
