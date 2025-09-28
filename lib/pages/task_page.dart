import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:my_business_app/pages/task_completion.dart';
import 'package:my_business_app/pages/training_page.dart';
import 'dart:io';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'package:image_gallery_saver_plus/image_gallery_saver_plus.dart';
import 'package:flutter/rendering.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'dart:typed_data';
import 'dart:ui' as ui;

import '../screens/category_screen.dart';
import '../screens/community.dart';
import '../screens/home_screen.dart';
import 'Simulator.dart';

class TaskPage extends StatefulWidget {
  final int initialIndex;
  const TaskPage({super.key, required this.initialIndex});

  @override
  State<TaskPage> createState() => _TaskPageState();
}

class _TaskPageState extends State<TaskPage> {
  final List<String> _crops = ["Wheat", "Rice", "Maize"];
  String _selectedCrop = "Wheat";
  int _selectedIndex = 0;
  final List _widgetOptions = [
    HomeScreen(initialIndex: 0,),
    CategoryScreen(initialIndex: 1,),
    SizedBox(),
    TrainingScreen(initialIndex: 3,),
    CommunityPage(initialIndex: 4,),
  ];
  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.initialIndex;
    _initializeTasks();
    _loadProgress();
  }
  void _onTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
    switch (index) {
      case 0:
        Navigator.pushReplacementNamed(context, "/home",
            arguments: {"index": index}
        );
        break;
      case 1:
        Navigator.pushReplacementNamed(context, "/category",
            arguments: {"index": index}
        );
        break;
      case 2:
        Navigator.pushReplacementNamed(context, "/task",
            arguments: {"index": index}
        );
        break;
      case 3:
        Navigator.pushReplacementNamed(context, "/training",
            arguments: {"index": index}
        );
        break;
      case 4:
        Navigator.pushReplacementNamed(context, "/community",
            arguments: {"index": index}
        );
        break;
    }
  }

  final Map<String, List<Map<String, String>>> _cropTasks = {
    "Wheat": [
      {
        "task": "🌱 Plough the land",
        "details": "Ploughing helps aerate the soil and prepare it for sowing.",
        "time": "2-3 days",
        "importance": "High"
      },
      {
        "task": "🌾 Sow the seeds",
        "details": "Use certified wheat seeds for better yield.",
        "time": "1 day",
        "importance": "High"
      },
      {
        "task": "💧 Water the field",
        "details": "Irrigate after 20 days of sowing, maintain moisture.",
        "time": "Regular",
        "importance": "Medium"
      },
      {
        "task": "🌿 Apply fertilizers",
        "details": "Apply nitrogen-rich fertilizers for growth.",
        "time": "At intervals",
        "importance": "Medium"
      },
      {
        "task": "🐛 Protect from pests",
        "details": "Spray eco-friendly pesticides if pest attack occurs.",
        "time": "As needed",
        "importance": "High"
      },
      {
        "task": "🌾 Harvest the crops",
        "details": "Harvest when wheat turns golden brown and dry.",
        "time": "2-4 days",
        "importance": "High"
      },
    ],
    "Rice": [
      {
        "task": "🌱 Prepare the paddy field",
        "details": "Level and flood the field before sowing.",
        "time": "2-3 days",
        "importance": "High"
      },
      {
        "task": "🌾 Transplant seedlings",
        "details": "Plant healthy seedlings at proper spacing.",
        "time": "1-2 days",
        "importance": "High"
      },
      {
        "task": "💧 Maintain water",
        "details": "Ensure continuous flooding up to 5cm depth.",
        "time": "Regular",
        "importance": "High"
      },
      {
        "task": "🌿 Apply fertilizers",
        "details": "Use urea and DAP in split doses.",
        "time": "At stages",
        "importance": "Medium"
      },
      {
        "task": "🐛 Pest & disease management",
        "details": "Monitor and spray when required.",
        "time": "As needed",
        "importance": "High"
      },
      {
        "task": "🌾 Harvest rice",
        "details": "Harvest when grains are mature and golden.",
        "time": "2-3 days",
        "importance": "High"
      },
    ],
    "Maize": [
      {
        "task": "🌱 Soil preparation",
        "details": "Deep ploughing and add compost manure.",
        "time": "2-3 days",
        "importance": "High"
      },
      {
        "task": "🌽 Seed sowing",
        "details": "Sow maize seeds at proper spacing.",
        "time": "1 day",
        "importance": "High"
      },
      {
        "task": "💧 Irrigation",
        "details": "Irrigate immediately after sowing and at intervals.",
        "time": "Regular",
        "importance": "High"
      },
      {
        "task": "🌿 Fertilizer application",
        "details": "Apply nitrogen, phosphorus, and potash fertilizers.",
        "time": "At growth stages",
        "importance": "Medium"
      },
      {
        "task": "🐛 Weed & pest control",
        "details": "Remove weeds and protect from pests.",
        "time": "As needed",
        "importance": "High"
      },
      {
        "task": "🌽 Harvest maize",
        "details": "Harvest when cobs are dry and kernels are hard.",
        "time": "2-3 days",
        "importance": "High"
      },
    ],
  };

  List<bool> _completed = [];
  List<File?> _uploadedImages = [];
  double _progress = 0.0;
  int _rewards = 0;
  int _currentTask = 0;

  final ImagePicker _picker = ImagePicker();


  void _initializeTasks() {
    final tasks = _cropTasks[_selectedCrop]!;
    _completed = List.generate(tasks.length, (index) => false);
    _uploadedImages = List.generate(tasks.length, (index) => null);
  }

  Future<void> _saveProgress() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString("completed_${_selectedCrop}", jsonEncode(_completed));
    prefs.setInt("rewards_${_selectedCrop}", _rewards);
    prefs.setDouble("progress_${_selectedCrop}", _progress);
  }

  Future<void> _loadProgress() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      if (prefs.containsKey("completed_${_selectedCrop}")) {
        _completed = List<bool>.from(
            jsonDecode(prefs.getString("completed_${_selectedCrop}")!));
        _progress = prefs.getDouble("progress_${_selectedCrop}") ?? 0.0;
        _rewards = prefs.getInt("rewards_${_selectedCrop}") ?? 0;
      }
    });
  }

  Future<void> _saveAndShareCertificate(dynamic _certificateKey) async {
    try {
      RenderRepaintBoundary boundary = _certificateKey.currentContext!
          .findRenderObject() as RenderRepaintBoundary;

      ui.Image image = await boundary.toImage(pixelRatio: 3.0);
      ByteData? byteData =
      await image.toByteData(format: ui.ImageByteFormat.png);
      Uint8List pngBytes = byteData!.buffer.asUint8List();

      // Save to temporary directory (for sharing)
      final directory = await getTemporaryDirectory();
      final file = File('${directory.path}/certificate_${_crops}.png');
      await file.writeAsBytes(pngBytes);

      // ✅ Save permanently to Gallery
      final result = await ImageGallerySaverPlus.saveImage( // Use ImageGallerySaverPlus
        Uint8List.fromList(pngBytes),
        quality: 100,
        name: "certificate_${_selectedCrop}", // Corrected to use _selectedCrop
      );
      debugPrint("Saved to gallery: $result");

      // ✅ Share the file
      await Share.shareXFiles(
        [XFile(file.path)],
        text: "🌾 My Farming Achievement!",
      );
    } catch (e) {
      debugPrint("Error generating certificate: $e");
    }
  }

  Future<void> _uploadImage(int index) async {
    final XFile? image = await _picker.pickImage(source: ImageSource.camera);

    if (image != null) {
      setState(() {
        _uploadedImages[index] = File(image.path);
        if (!_completed[index]) {
          _completed[index] = true;
          _rewards += 10; // reward points
          _progress =
              _completed.where((c) => c).length / _cropTasks[_selectedCrop]!.length;
        }
      });

      await _saveProgress();

      // SnackBar for task completion
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.green.shade700,
          content: Text(
            "✅ Step '${_cropTasks[_selectedCrop]![index]["task"]}' completed! +10 points",
            style: const TextStyle(color: Colors.white),
          ),
          duration: const Duration(seconds: 2),
        ),
      );

      // If all tasks are completed, navigate to certificate screen
      if (_completed.every((c) => c)) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => TaskCompletionScreen(
              userName: "Akash Singh", // fetch real user name if available
              crop: _selectedCrop,
              rewards: _rewards,
              badge: "Master Farmer Badge",
            ),
          ),
        );
      }
    }
  }



  void _nextTask() {
    if (_currentTask < _cropTasks[_selectedCrop]!.length - 1) {
      setState(() => _currentTask++);
    }
  }

  void _prevTask() {
    if (_currentTask > 0) {
      setState(() => _currentTask--);
    }
  }

  @override
  Widget build(BuildContext context) {
    final tasks = _cropTasks[_selectedCrop]!;
    final task = tasks[_currentTask];
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Farming Tasks"),
        backgroundColor: const Color(0xFF2E7D32),
      ),
      // Inside the body of your Scaffold (within build method)
      body: SingleChildScrollView(
        child: SizedBox(
          child: Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFC8E6C9), Color(0xFFA5D6A7)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Column(
              children: [
                // Crop Selector
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: DropdownButtonFormField<String>(
                    value: _selectedCrop,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    dropdownColor: Colors.white,
                    items: _crops.map((crop) {
                      return DropdownMenuItem(
                        value: crop,
                        child: Text(
                          crop,
                          style: TextStyle(
                            color: crop == _selectedCrop ? Colors.green.shade800 : Colors.black,
                            fontWeight: crop == _selectedCrop ? FontWeight.bold : FontWeight.normal,
                          ),
                        ),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        _selectedCrop = value!;
                        _initializeTasks();
                        _progress = 0.0;
                        _rewards = 0;
                        _currentTask = 0;
                      });
                    },
                  ),
                ),
          
                // Progress + Rewards
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: TweenAnimationBuilder<double>(
                          tween: Tween<double>(begin: 0, end: _progress),
                          duration: const Duration(milliseconds: 500),
                          builder: (context, value, _) {
                            return LinearProgressIndicator(
                              value: value,
                              minHeight: 14,
                              backgroundColor: Colors.grey[300],
                              color: Colors.green.shade700,
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        "Progress: ${(_progress * 100).toStringAsFixed(0)}%",
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Rewards: $_rewards 🎁",
                            style: const TextStyle(fontSize: 14, color: Colors.black87),
                          ),
                          const SizedBox(width: 12),
                          if (_progress >= 1.0)
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.orange.shade600,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Text(
                                "🏅 Badge Achieved!",
                                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                              ),
                            )
                        ],
                      ),
                    ],
                  ),
                ),
          
                const Divider(),
          
                // 🌾 Yield Predictor Section
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    children: [
                      Text(
                        "🌱 Crop Yield Predictors",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.green.shade800,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Expanded(
                            child: Card(
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                              elevation: 4,
                              child: InkWell(
                                onTap: () {
                                  Navigator.pushNamed(context, "/rice_simulator");
                                },
                                child: Column(
                                  children: [
                                    ClipRRect(
                                      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                                      child: Image.asset(
                                        'assets/images/rice.jpeg',
                                        height: 120,
                                        width: double.infinity,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Text(
                                        "Rice Yield Predictor",
                                        textAlign: TextAlign.center,
                                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Card(
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                              elevation: 4,
                              child: InkWell(
                                onTap: () {
                                  //Navigator.pushNamed(context, "/wheatYieldPredictor");
                                },
                                child: Column(
                                  children: [
                                    ClipRRect(
                                      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                                      child: Image.asset(
                                        'assets/images/wheat.jpg',
                                        height: 120,
                                        width: double.infinity,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Text(
                                        "Wheat Yield Predictor",
                                        textAlign: TextAlign.center,
                                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
          
                const Divider(),

                // Fixed Size Task Upload Section (with Next & Previous buttons)
                Container(
                  constraints: BoxConstraints(maxHeight: 550),
                  child: Card(
                    margin: const EdgeInsets.all(12),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    elevation: 6,
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        children: [
                          Text(
                            _cropTasks[_selectedCrop]![_currentTask]["task"]!,
                            textAlign: TextAlign.center,
                            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black87),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            _cropTasks[_selectedCrop]![_currentTask]["details"]!,
                            textAlign: TextAlign.center,
                            style: const TextStyle(fontSize: 16, height: 1.4, color: Colors.black87),
                          ),
                          const SizedBox(height: 10),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Chip(
                                label: Text("⏳ ${_cropTasks[_selectedCrop]![_currentTask]["time"]}"),
                                backgroundColor: Colors.green.shade50,
                              ),
                              Chip(
                                label: Text("⭐ ${_cropTasks[_selectedCrop]![_currentTask]["importance"]}"),
                                backgroundColor: Colors.yellow.shade50,
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          _uploadedImages[_currentTask] != null
                              ? ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Image.file(_uploadedImages[_currentTask]!,
                                  height: 200, width: double.infinity, fit: BoxFit.cover))
                              : const SizedBox(height: 200, child: Center(child: Text("No Image Uploaded"))),
                          const SizedBox(height: 12),
                          ElevatedButton.icon(
                            onPressed: () => _uploadImage(_currentTask),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _completed[_currentTask] ? Colors.grey : Colors.green.shade700,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
                            ),
                            icon: const Icon(Icons.upload, color: Colors.white),
                            label: Text(
                              _completed[_currentTask] ? "Done" : "Upload Proof",
                              style: const TextStyle(color: Colors.white),
                            ),
                          ),
                          const SizedBox(height: 16),

                          // Navigation Buttons
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              OutlinedButton.icon(
                                onPressed: _currentTask > 0 ? _prevTask : null,
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: Colors.grey[800],
                                  side: BorderSide(color: Colors.grey.shade500),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                ),
                                icon: const Icon(Icons.arrow_back),
                                label: const Text("Previous"),
                              ),
                              ElevatedButton.icon(
                                onPressed: (_completed[_currentTask] && _currentTask < _cropTasks[_selectedCrop]!.length - 1)
                                    ? _nextTask
                                    : null,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: (_completed[_currentTask] && _currentTask < _cropTasks[_selectedCrop]!.length - 1)
                                      ? Colors.green.shade800
                                      : Colors.grey.shade400,
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                  padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
                                ),
                                icon: const Icon(Icons.arrow_forward, color: Colors.white),
                                label: const Text("Next", style: TextStyle(color: Colors.white)),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                // ✅ Task Progress Stars Section
                Container(
                  height: 100,
                  padding: const EdgeInsets.all(8),
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: _cropTasks[_selectedCrop]!.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 8),
                    itemBuilder: (context, index) {
                      bool done = _completed[index];
                      bool current = index == _currentTask;
                      return Column(
                        children: [
                          CircleAvatar(
                            backgroundColor: current ? Colors.orange : (done ? Colors.green.shade700 : Colors.grey.shade400),
                            child: Icon(
                              done ? Icons.check : (current ? Icons.star : Icons.circle),
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 4),
                          SizedBox(
                            width: 60,
                            child: Text(
                              "Step ${index + 1}",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: current ? FontWeight.bold : FontWeight.normal,
                                color: current ? Colors.orange.shade900 : Colors.black,
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onTapped,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white, // navbar background
        selectedItemColor: Colors.green.shade700, // icon + label when active
        unselectedItemColor: Colors.grey.shade600, // icon + label when inactive
        showUnselectedLabels: false, // keep labels visible always
        showSelectedLabels: true,
        selectedIconTheme: IconThemeData(
          color: Colors.green,
        ),
        selectedLabelStyle: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 14,
          color: Colors.green,
        ),
        unselectedLabelStyle: const TextStyle(
          fontSize: 12,
        ),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.category),
            label: "Category",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.camera_alt),
            label: "Tasks",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.school),
            label: "Training",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.people),
            label: "Community",
          ),
        ],
      ),
    );
  }
}
