import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class DripIrrigationPage extends StatefulWidget {
  const DripIrrigationPage({super.key});

  @override
  State<DripIrrigationPage> createState() => _DripIrrigationPageState();
}

class _DripIrrigationPageState extends State<DripIrrigationPage> {
  late VideoPlayerController _videoController;

  @override
  void initState() {
    super.initState();
    _videoController = VideoPlayerController.network(
      "https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4", // replace later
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
      // Blissful gradient AppBar
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF43A047), Color(0xFF66BB6A)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        title: const Text(
          "💧 Drip & Micro Irrigation",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        elevation: 6,
      ),

      backgroundColor: Colors.grey[100],

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Title
            Text(
              "💧 Drip & Micro Irrigation",
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.teal.shade800,
              ),
            ),
            const SizedBox(height: 12),

            // Info Card
            Card(
              color: Colors.lightBlue.shade50,
              elevation: 6,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "📖 English",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.teal.shade700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    RichText(
                      text: TextSpan(
                        style: const TextStyle(fontSize: 15, height: 1.5, color: Colors.black87),
                        children: [
                          const TextSpan(text: "Drip irrigation and micro-irrigation are advanced irrigation techniques designed to supply water "),
                          TextSpan(
                            text: "directly to the roots ",
                            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue.shade800),
                          ),
                          const TextSpan(text: "of plants in the form of small, controlled drops. Unlike traditional flood irrigation, these methods "),
                          TextSpan(
                            text: "save up to 60–70% water ",
                            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red.shade700),
                          ),
                          const TextSpan(
                              text:
                              "by minimizing evaporation and deep percolation losses. They can also be integrated with "),
                          TextSpan(
                            text: "fertigation (fertilizer + irrigation) ",
                            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.brown),
                          ),
                          const TextSpan(
                              text:
                              "to ensure precise nutrient delivery. Drip irrigation is ideal for horticulture crops, orchards, and vegetables. It reduces weed growth, improves soil structure, and increases crop productivity. Moreover, by delivering water exactly where needed, it lowers energy costs and promotes sustainable water use."),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    Text(
                      "📖 हिंदी",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.deepOrange.shade700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    RichText(
                      text: TextSpan(
                        style: const TextStyle(fontSize: 15, height: 1.5, color: Colors.black87),
                        children: [
                          const TextSpan(
                              text:
                              "ड्रिप सिंचाई और माइक्रो-सिंचाई उन्नत तकनीकें हैं जो पानी को "),
                          TextSpan(
                              text: "सीधे पौधों की जड़ों तक बूंद-बूंद ",
                              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue.shade800)),
                          const TextSpan(
                              text:
                              "पहुंचाती हैं। पारंपरिक बाढ़ सिंचाई की तुलना में ये तकनीकें "),
                          TextSpan(
                              text: "60–70% तक पानी बचाती हैं ",
                              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red.shade700)),
                          const TextSpan(
                              text:
                              "क्योंकि इनमें वाष्पीकरण और रिसाव की हानि बहुत कम होती है। इन्हें "),
                          TextSpan(
                              text: "फर्टिगेशन (खाद + सिंचाई) ",
                              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.brown)),
                          const TextSpan(
                              text:
                              "के साथ भी जोड़ा जा सकता है जिससे पौधों को पोषक तत्व सटीक मात्रा में मिलते हैं। यह तकनीक बागवानी, फलदार वृक्षों और सब्जियों के लिए आदर्श है। इससे खरपतवार कम होता है, मिट्टी की संरचना सुधरती है और उत्पादन बढ़ता है। इसके अलावा, यह पानी को केवल आवश्यक स्थान पर पहुँचाकर ऊर्जा लागत घटाती है और टिकाऊ जल उपयोग को बढ़ावा देती है।"),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Video Section
            Text(
              "🎥 Videos",
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: Colors.teal.shade900,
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
                backgroundColor: Colors.teal.shade600,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Image Carousel (Blissful design)
            Text(
              "🖼️ Images",
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: Colors.teal.shade900,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 200,
              child: PageView(
                controller: PageController(viewportFraction: 0.9),
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.asset(
                      "assets/images/drip_irrigation.webp",
                      fit: BoxFit.cover,
                    ),
                  ),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.asset(
                      "assets/images/drip_irrigation.webp",
                      fit: BoxFit.cover,
                    ),
                  ),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.asset(
                      "assets/images/drip_irrigation.webp",
                      fit: BoxFit.cover,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
