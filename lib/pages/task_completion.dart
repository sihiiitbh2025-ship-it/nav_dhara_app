import 'package:flutter/material.dart';
import 'dart:ui' as ui;
import 'dart:typed_data';
import 'dart:io'; // ✅ Needed for File
import 'package:share_plus/share_plus.dart';
import 'package:path_provider/path_provider.dart'; // ✅ Needed for temp directory
import 'package:flutter/rendering.dart';

class TaskCompletionScreen extends StatefulWidget {
  final String userName;
  final String crop;
  final int rewards;
  final String badge;

  const TaskCompletionScreen({
    super.key,
    required this.userName,
    required this.crop,
    required this.rewards,
    required this.badge,
  });

  @override
  State<TaskCompletionScreen> createState() => _TaskCompletionScreenState();
}

class _TaskCompletionScreenState extends State<TaskCompletionScreen> {
  final GlobalKey _certificateKey = GlobalKey(); // ✅ GlobalKey for RepaintBoundary

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Certificate"),
        backgroundColor: Colors.green.shade700,
      ),
      body: Center(
        child: RepaintBoundary(
          key: _certificateKey, // ✅ attach key here
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: Colors.green.shade700, width: 3),
              borderRadius: BorderRadius.circular(16),
            ),
            width: 350,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset("assets/images/nav_dhara.png", height: 80), // your app logo
                const SizedBox(height: 12),
                Text(
                  "Certificate of Completion",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.green.shade900,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                Text(
                  "${widget.userName} has successfully completed all tasks for ${widget.crop}!",
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 16,color: Colors.black),
                ),
                const SizedBox(height: 12),
                Text(
                  "Rewards Earned: ${widget.rewards} 🎁",
                  style: const TextStyle(fontSize: 16,color: Colors.black),
                ),
                const SizedBox(height: 8),
                Text(
                  "Badge Awarded: ${widget.badge} 🏅",
                  style: const TextStyle(fontSize: 16,color: Colors.black),
                ),
                const SizedBox(height: 12),
                ElevatedButton.icon(
                  onPressed: _saveAndShareCertificate,
                  icon: const Icon(Icons.share),
                  label: const Text("Save & Share"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green.shade500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _saveAndShareCertificate() async {
    try {
      RenderRepaintBoundary boundary = _certificateKey.currentContext!
          .findRenderObject() as RenderRepaintBoundary;

      ui.Image image = await boundary.toImage(pixelRatio: 3.0);
      ByteData? byteData =
      await image.toByteData(format: ui.ImageByteFormat.png);
      Uint8List pngBytes = byteData!.buffer.asUint8List();

      final directory = await getTemporaryDirectory();
      final file = File('${directory.path}/certificate_${widget.crop}.png');
      await file.writeAsBytes(pngBytes);

      await Share.shareXFiles(
        [XFile(file.path)],
        text: "🌾 My Farming Achievement!",
      );
    } catch (e) {
      debugPrint("Error generating certificate: $e");
    }
  }
}
