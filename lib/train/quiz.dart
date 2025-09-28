import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class QuizPage extends StatefulWidget {
  final List<String> badges;
  const QuizPage({super.key, required this.badges});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  int _currentQuestion = 0;
  int _score = 0;
  bool _answered = false;
  String _selectedOption = "";
  String _selectedTopic = "Soil & Water"; // Default Topic
  List<String> earnedBadges = [];

  // Different topics with questions
  final Map<String, List<Map<String, dynamic>>> _quizTopics = {
    "Soil & Water": [
      {
        "question": "💧 Best time to water crops?",
        "options": ["Afternoon", "Evening", "Early Morning", "Night"],
        "answer": "Early Morning",
        "explanation":
        "Watering in the early morning reduces evaporation and helps crops absorb more water."
      },
      {
        "question": "🌱 Which practice improves soil fertility?",
        "options": ["Monocropping", "Crop Rotation", "Burning Fields", "Overwatering"],
        "answer": "Crop Rotation",
        "explanation":
        "Crop rotation helps restore nutrients in soil, reduces pests, and increases yield."
      },
      {
        "question": "🚜 Which fertilizer is organic?",
        "options": ["Compost", "Urea", "DAP", "Potash"],
        "answer": "Compost",
        "explanation": "Compost is made from organic matter and improves soil health naturally."
      },
    ],
    "Crops & Seeds": [
      {
        "question": "🌾 Best season to sow wheat?",
        "options": ["Kharif", "Rabi", "Zaid", "Monsoon"],
        "answer": "Rabi",
        "explanation": "Wheat is a Rabi crop, usually sown in winter and harvested in summer."
      },
      {
        "question": "🌿 Which seed treatment prevents fungus?",
        "options": ["Salt", "Fungicide", "Water", "Oil"],
        "answer": "Fungicide",
        "explanation": "Fungicide treatment helps protect seeds from fungal infections."
      },
    ],
    "Technology in Farming": [
      {
        "question": "🚁 Drones in farming are used for?",
        "options": [
          "Spraying fertilizers",
          "Entertainment",
          "Transporting animals",
          "Digging soil"
        ],
        "answer": "Spraying fertilizers",
        "explanation":
        "Drones are modern tools for spraying fertilizers, pesticides, and monitoring fields."
      },
      {
        "question": "📱 What does 'precision farming' mean?",
        "options": [
          "Farming with luck",
          "Using modern tools & data",
          "Planting randomly",
          "Overusing water"
        ],
        "answer": "Using modern tools & data",
        "explanation":
        "Precision farming uses GPS, sensors, and data to optimize crop growth and yield."
      },
    ],
  };

  void _checkAnswer(String option) {
    setState(() {
      _answered = true;
      _selectedOption = option;
      if (option == _quizTopics[_selectedTopic]![_currentQuestion]["answer"]) {
        _score++;
      }
    });
  }

  void _nextQuestion() async {
    setState(() {
      if (_currentQuestion < _quizTopics[_selectedTopic]!.length - 1) {
        _currentQuestion++;
        _answered = false;
        _selectedOption = "";
      } else {
        _showResult();
      }
    });
  }

  void _showResult() async {
    String badge = "";
    if (_score == _quizTopics[_selectedTopic]!.length) {
      badge = "🏆 ${_selectedTopic} Master";
      earnedBadges.add(badge);

      // Save badges
      final prefs = await SharedPreferences.getInstance();
      List<String> savedBadges = prefs.getStringList("badges") ?? [];
      if (!savedBadges.contains(badge)) {
        savedBadges.add(badge);
        await prefs.setStringList("badges", savedBadges);
      }
    }

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("🎉 Quiz Completed!"),
        content: Text(
          "Your Score: $_score / ${_quizTopics[_selectedTopic]!.length}\n\n"
              "${badge.isNotEmpty ? "🌟 You earned a new badge: $badge" : "👍 Keep Learning and Improving!"}",
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                _currentQuestion = 0;
                _score = 0;
                _answered = false;
                _selectedOption = "";
              });
            },
            child: const Text("Restart"),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final question = _quizTopics[_selectedTopic]![_currentQuestion];

    return Scaffold(
      backgroundColor: const Color(0xFFF1F8E9),
      appBar: AppBar(
        title: Text("🌾 Quiz - $_selectedTopic"),
        backgroundColor: const Color(0xFF2E7D32),
        actions: [
          DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              dropdownColor: Colors.white,
              value: _selectedTopic,
              icon: const Icon(Icons.arrow_drop_down, color: Colors.white),
              items: _quizTopics.keys.map((String topic) {
                return DropdownMenuItem<String>(
                  value: topic,
                  child: Text(topic, style: const TextStyle(color: Colors.black)),
                );
              }).toList(),
              onChanged: (String? newValue) {
                setState(() {
                  _selectedTopic = newValue!;
                  _currentQuestion = 0;
                  _score = 0;
                  _answered = false;
                  _selectedOption = "";
                });
              },
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Progress Bar
            LinearProgressIndicator(
              value: (_currentQuestion + 1) / _quizTopics[_selectedTopic]!.length,
              color: Colors.green,
              backgroundColor: Colors.grey[300],
            ),
            const SizedBox(height: 16),

            // Question Number
            Text(
              "Question ${_currentQuestion + 1} of ${_quizTopics[_selectedTopic]!.length}",
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
            ),
            const SizedBox(height: 16),

            // Question Text
            Card(
              color: Colors.white,
              elevation: 5,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  question["question"],
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: Colors.black87),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Options
            ...question["options"].map<Widget>((option) {
              bool isCorrect = option == question["answer"];
              bool isSelected = option == _selectedOption;

              return GestureDetector(
                onTap: _answered ? null : () => _checkAnswer(option),
                child: Card(
                  color: _answered
                      ? isCorrect
                      ? Colors.green[300]
                      : isSelected
                      ? Colors.red[300]
                      : Colors.white
                      : Colors.white,
                  elevation: 3,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  child: ListTile(
                    title: Text(option, style: const TextStyle(fontSize: 16, color: Colors.black)),
                    trailing: _answered && isCorrect
                        ? const Icon(Icons.check_circle, color: Colors.green)
                        : _answered && isSelected
                        ? const Icon(Icons.cancel, color: Colors.red)
                        : null,
                  ),
                ),
              );
            }).toList(),

            const SizedBox(height: 20),

            // Explanation
            if (_answered)
              Text(
                question["explanation"],
                style: const TextStyle(fontSize: 16, fontStyle: FontStyle.italic, color: Colors.black87),
              ),

            const Spacer(),

            // Next Button
            ElevatedButton(
              onPressed: _answered ? _nextQuestion : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                minimumSize: const Size(double.infinity, 50),
              ),
              child: Text(
                _currentQuestion == _quizTopics[_selectedTopic]!.length - 1 ? "Finish Quiz" : "Next",
                style: const TextStyle(fontSize: 18, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
