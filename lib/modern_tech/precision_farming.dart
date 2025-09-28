import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart'; // for videos

class PrecisionFarmingPage extends StatefulWidget {
  const PrecisionFarmingPage({super.key});

  @override
  State<PrecisionFarmingPage> createState() => _PrecisionFarmingPageState();
}

class _PrecisionFarmingPageState extends State<PrecisionFarmingPage> {
  late VideoPlayerController _videoController;

  @override
  void initState() {
    super.initState();
    _videoController = VideoPlayerController.network(
      "https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4",
    )..initialize().then((_) {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _videoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("Precision Farming"),
        backgroundColor: Colors.green.shade700,
        elevation: 4,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Title
            Text(
              "🌱 Precision Farming",
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.green.shade800,
              ),
            ),
            const SizedBox(height: 12),

            // Description Card with colors
            Card(
              color: Colors.green.shade50, // light green background
              elevation: 5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "📖 English",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                        color: Colors.green.shade800,
                      ),
                    ),
                    const SizedBox(height: 8),
                    RichText(
                      text: TextSpan(
                        style: const TextStyle(fontSize: 15, height: 1.5, color: Colors.black87),
                        children: [
                          const TextSpan(text: "Precision farming, also known as "),
                          TextSpan(
                              text: "site-specific crop management, ",
                              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue.shade700)),
                          const TextSpan(
                              text:
                              "is a modern agricultural technique that uses advanced technologies such as "),
                          TextSpan(
                              text: "GPS, GIS, drones, remote sensing, ",
                              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.deepPurple)),
                          const TextSpan(
                              text:
                              "and smart sensors to monitor soil health, crop growth, water availability, and nutrient requirements. The main goal is to optimize use of "),
                          TextSpan(
                              text: "seeds, fertilizers, pesticides, and water ",
                              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.brown)),
                          const TextSpan(
                              text:
                              "so they are applied only where needed. This reduces costs, minimizes environmental impact, and increases yield."),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),

                    Text(
                      "📖 हिंदी",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                        color: Colors.red.shade700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    RichText(
                      text: TextSpan(
                        style: const TextStyle(fontSize: 15, height: 1.5, color: Colors.black87),
                        children: [
                          const TextSpan(
                              text:
                              "प्रिसीजन फार्मिंग, जिसे "),
                          TextSpan(
                              text: "साइट-स्पेसिफिक फसल प्रबंधन ",
                              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue.shade700)),
                          const TextSpan(
                              text:
                              "भी कहा जाता है, एक आधुनिक कृषि तकनीक है जिसमें "),
                          TextSpan(
                              text: "जीपीएस, जीआईएस, ड्रोन, रिमोट सेंसिंग ",
                              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.deepPurple)),
                          const TextSpan(
                              text:
                              "और स्मार्ट सेंसर जैसी उन्नत तकनीकों का उपयोग किया जाता है। इसका मुख्य उद्देश्य "),
                          TextSpan(
                              text: "बीज, खाद, कीटनाशक और सिंचाई जल ",
                              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.brown)),
                          const TextSpan(
                              text:
                              "जैसे संसाधनों का कुशल उपयोग करना है। यह तकनीक लागत कम करती है, पर्यावरणीय प्रभाव घटाती है और उत्पादन बढ़ाती है।"),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Videos Section
            Text(
              "🎥 Videos",
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: Colors.blueGrey[900],
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            _videoController.value.isInitialized
                ? AspectRatio(
              aspectRatio: _videoController.value.aspectRatio,
              child: VideoPlayer(_videoController),
            )
                : const Center(child: CircularProgressIndicator()),
            const SizedBox(height: 8),
            ElevatedButton.icon(
              onPressed: () {
                setState(() {
                  _videoController.value.isPlaying
                      ? _videoController.pause()
                      : _videoController.play();
                });
              },
              icon: Icon(
                _videoController.value.isPlaying ? Icons.pause : Icons.play_arrow,
              ),
              label: Text(_videoController.value.isPlaying ? "Pause" : "Play"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green.shade600,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Images Section
            Text(
              "🖼️ Images",
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: Colors.blueGrey[900],
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            GridView.count(
              shrinkWrap: true,
              crossAxisCount: 2,
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    "assets/images/pf_2.jpeg",
                    fit: BoxFit.cover,
                  ),
                ),
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    "assets/images/pf_1.jpeg",
                    fit: BoxFit.cover,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
