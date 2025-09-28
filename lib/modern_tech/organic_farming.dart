import 'package:flutter/material.dart';

class OrganicFarmingPage extends StatelessWidget {
  const OrganicFarmingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green.shade50,
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: const Text(
          "Organic & Natural Farming",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 6,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(18.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Highlight Section
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.green.shade400, Colors.green.shade200],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                padding: const EdgeInsets.all(20),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "🌿 Organic & Natural Farming",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 12),
                    Text(
                      "✅ Avoids synthetic chemicals\n"
                          "✅ Uses compost, bio-fertilizers, neem-based pesticides, cow dung/urine\n"
                          "✅ Builds soil fertility & long-term sustainability\n"
                          "✅ Growing demand in markets → better profits",
                      style: TextStyle(fontSize: 16, color: Colors.white),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Grid Images
              const Text("📸 Images",
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.green)),
              const SizedBox(height: 10),
              GridView.count(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                children: [
                  buildImageTile("assets/images/organic1.jpg"),
                  buildImageTile("assets/images/organic2.jpg"),
                  buildImageTile("assets/images/organic3.jpg"),
                  buildImageTile("assets/images/organic4.jpg"),
                ],
              ),
              const SizedBox(height: 20),

              // Videos Section
              const Text("🎥 Videos",
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.green)),
              const SizedBox(height: 10),
              buildVideoTile("https://www.youtube.com/watch?v=8XoJz7f8VwE"),
              buildVideoTile("https://www.youtube.com/watch?v=3U2vnxbZ9kg"),
              const SizedBox(height: 20),

              // Documentation (Expandable)
              const Text("📑 Documentation",
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.green)),
              const SizedBox(height: 10),
              buildDocExpansion("Organic Farming Practices",
                  "Composting, crop rotation, green manure, and biological pest control methods."),
              buildDocExpansion("Neem-based Solutions",
                  "Details on how neem oil and neem cake can be used as natural pesticides."),
              buildDocExpansion("Market Opportunities",
                  "Rising consumer demand for organic produce ensures better profitability."),
            ],
          ),
        ),
      ),
    );
  }

  // Helper: Image Grid Tile
  static Widget buildImageTile(String path) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Image.asset(
        path,
        fit: BoxFit.cover,
      ),
    );
  }

  // Helper: Video Card
  static Widget buildVideoTile(String url) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 4,
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading:
        const Icon(Icons.play_circle_fill, color: Colors.red, size: 40),
        title: const Text("Watch Video"),
        subtitle: Text(url),
        onTap: () {
          // Later add YouTube player integration
        },
      ),
    );
  }

  // Helper: Expandable Documentation
  static Widget buildDocExpansion(String title, String desc) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 3,
      margin: const EdgeInsets.only(bottom: 10),
      child: ExpansionTile(
        leading: const Icon(Icons.article, color: Colors.green),
        title: Text(title,
            style: const TextStyle(fontWeight: FontWeight.bold)),
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Text(desc, style: const TextStyle(fontSize: 15)),
          )
        ],
      ),
    );
  }
}
