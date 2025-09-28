import 'package:flutter/material.dart';

class ConservationAgriPage extends StatefulWidget {
  const ConservationAgriPage({super.key});

  @override
  State<ConservationAgriPage> createState() => _ConservationAgriPageState();
}

class _ConservationAgriPageState extends State<ConservationAgriPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey.shade50,
      appBar: AppBar(
        backgroundColor: Colors.blueGrey,
        title: const Text(
          "Conservation Agriculture",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 6,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Hero Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.blueGrey.shade700, Colors.blueGrey.shade400],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: Column(
                children: const [
                  Icon(Icons.landscape, color: Colors.white, size: 80),
                  SizedBox(height: 12),
                  Text(
                    "🌾 Conservation Agriculture",
                    style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 8),
                  Text(
                    "Farming system that protects soil & environment "
                        "using minimal tillage, crop rotation & cover crops.",
                    style: TextStyle(fontSize: 16, color: Colors.white70),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Step Boxes
            buildStepBox("1️⃣ Minimal Tillage",
                "Practice no-till or reduced tillage to maintain soil structure."),
            buildStepBox("2️⃣ Crop Rotation",
                "Rotate crops to improve fertility & break pest cycles."),
            buildStepBox("3️⃣ Cover Crops",
                "Use cover crops to maintain soil moisture & reduce erosion."),
            const SizedBox(height: 20),

            // Masonry-like Images
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text("📸 Images",
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.blueGrey)),
              ),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                buildImageTile("assets/images/cons1.jpg", 160, 120),
                buildImageTile("assets/images/cons2.jpg", 120, 160),
                buildImageTile("assets/images/cons3.jpg", 160, 160),
                buildImageTile("assets/images/cons4.jpg", 140, 120),
              ],
            ),
            const SizedBox(height: 20),

            // Video Section
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text("🎥 Videos",
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.blueGrey)),
              ),
            ),
            const SizedBox(height: 10),
            buildVideoPreview("No-Till Farming Basics",
                "https://www.youtube.com/watch?v=XzB8X_f1j3Q"),
            buildVideoPreview("Benefits of Conservation Agriculture",
                "https://www.youtube.com/watch?v=0zO8uV7O7xE"),
            const SizedBox(height: 20),

            // Tabbed Documentation
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text("📑 Documentation",
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.blueGrey)),
              ),
            ),
            const SizedBox(height: 10),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                      color: Colors.grey.shade300,
                      blurRadius: 6,
                      offset: const Offset(0, 4))
                ],
              ),
              child: Column(
                children: [
                  TabBar(
                    controller: _tabController,
                    indicatorColor: Colors.blueGrey,
                    labelColor: Colors.blueGrey,
                    unselectedLabelColor: Colors.grey,
                    tabs: const [
                      Tab(text: "Concept"),
                      Tab(text: "Practices"),
                      Tab(text: "Benefits"),
                    ],
                  ),
                  SizedBox(
                    height: 140,
                    child: TabBarView(
                      controller: _tabController,
                      children: const [
                        Padding(
                          padding: EdgeInsets.all(12.0),
                          child: Text(
                              "Conservation agriculture focuses on protecting soil, biodiversity, and natural resources by reducing intensive practices.",
                            style: TextStyle(
                              color: Colors.blueGrey
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.all(12.0),
                          child: Text(
                              "Key practices: minimal tillage, crop rotation, cover crops, integrated nutrient & pest management.",
                            style: TextStyle(
                                color: Colors.blueGrey
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.all(12.0),
                          child: Text(
                              "Benefits: improves soil health, reduces erosion, conserves water, lowers input costs, enhances long-term sustainability.",
                            style: TextStyle(
                                color: Colors.blueGrey
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  // Helpers
  static Widget buildStepBox(String title, String desc) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
              color: Colors.grey.shade300,
              blurRadius: 6,
              offset: const Offset(0, 4))
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style:
              const TextStyle(fontWeight: FontWeight.bold, fontSize: 18,color: Colors.grey)),
          const SizedBox(height: 6),
          Text(desc, style: const TextStyle(fontSize: 15,color: Color(
              0xff4a4848))),
        ],
      ),
    );
  }

  static Widget buildImageTile(String path, double w, double h) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Image.asset(path, width: w, height: h, fit: BoxFit.cover),
    );
  }

  static Widget buildVideoPreview(String title, String url) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 3,
      child: Column(
        children: [
          Container(
            height: 150,
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
              image: DecorationImage(
                image: AssetImage("assets/images/video_placeholder.jpg"),
                fit: BoxFit.cover,
              ),
            ),
            child: const Center(
              child: Icon(Icons.play_circle_fill,
                  color: Colors.white, size: 60),
            ),
          ),
          ListTile(
            title: Text(title,
                style: const TextStyle(fontWeight: FontWeight.bold,color: Colors.grey)),
            subtitle: Text(url),
            onTap: () {
              // add YouTube player later
            },
          ),
        ],
      ),
    );
  }
}
