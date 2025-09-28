import 'dart:math';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:percent_indicator/percent_indicator.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: DashboardScreen(),
  ));
}

// ------------------------ MODELS ------------------------
class Task {
  String name;
  bool completed;
  int points;
  Task({required this.name, this.completed = false, this.points = 10});
}

class FarmPlot {
  bool hasCrop;
  double growth;
  bool ecoPracticeApplied;
  FarmPlot({this.hasCrop = false, this.growth = 0.0, this.ecoPracticeApplied = false});
}

class Badge {
  String name;
  String animationAsset;
  bool unlocked;
  Badge({required this.name, required this.animationAsset, this.unlocked = false});
}

class FarmerData {
  int day;
  int sustainabilityScore;
  List<Task> tasks;
  List<FarmPlot> plots;
  List<Badge> badges;

  FarmerData({
    this.day = 1,
    this.sustainabilityScore = 0,
    required this.tasks,
    required this.plots,
    required this.badges,
  });
}

// ------------------------ DASHBOARD ------------------------
class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  late FarmerData farmer;
  String weather = "Sunny";
  final Random random = Random();

  @override
  void initState() {
    super.initState();
    farmer = FarmerData(
      tasks: [
        Task(name: "Mulch 3 plots"),
        Task(name: "Use bio-pesticides"),
        Task(name: "Practice crop rotation"),
      ],
      plots: List.generate(6, (_) => FarmPlot()),
      badges: [
        Badge(name: "Eco Novice", animationAsset: "assets/badge.json"),
        Badge(name: "Water Saver", animationAsset: "assets/badge.json"),
      ],
    );
  }

  void startDay() {
    setState(() {
      int val = random.nextInt(3);
      weather = val == 0 ? "Sunny" : val == 1 ? "Rainy" : "Cloudy";
      for (var t in farmer.tasks) t.completed = false;
    });
  }

  void completeTask(Task task) {
    setState(() {
      task.completed = true;
      farmer.sustainabilityScore += task.points;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("🌱 Sustainable Farm"), backgroundColor: Colors.green[700]),
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.lightBlue[200]!, Colors.green[200]!],
              ),
            ),
          ),
          if (weather == "Rainy")
            Positioned.fill(child: Lottie.asset("assets/rain.json", repeat: true)),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    ResourceCard(label: "Sustainability", value: farmer.sustainabilityScore.toString()),
                    ResourceCard(label: "Day", value: farmer.day.toString()),
                  ],
                ),
                const SizedBox(height: 10),
                const Text("Daily Tasks", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                Expanded(
                  child: ListView.builder(
                    itemCount: farmer.tasks.length,
                    itemBuilder: (context, index) {
                      final task = farmer.tasks[index];
                      return CheckboxListTile(
                        title: Text(task.name),
                        value: task.completed,
                        onChanged: (val) => completeTask(task),
                      );
                    },
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    ElevatedButton(onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => FarmScreen(farmer: farmer)));
                    }, child: const Text("Farm")),
                    ElevatedButton(onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => QuestScreen(farmer: farmer)));
                    }, child: const Text("Quests")),
                    ElevatedButton(onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => RewardScreen(farmer: farmer)));
                    }, child: const Text("Rewards")),
                  ],
                ),
                const SizedBox(height: 10),
                ElevatedButton(onPressed: startDay, child: const Text("Start Day"))
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ------------------------ RESOURCE CARD ------------------------
class ResourceCard extends StatelessWidget {
  final String label;
  final String value;
  const ResourceCard({super.key, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
            Text(value, style: const TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}

// ------------------------ FARM SCREEN ------------------------
class FarmScreen extends StatefulWidget {
  final FarmerData farmer;
  const FarmScreen({required this.farmer, super.key});

  @override
  State<FarmScreen> createState() => _FarmScreenState();
}

class _FarmScreenState extends State<FarmScreen> {
  void applyEcoPractice(FarmPlot plot) {
    setState(() {
      plot.ecoPracticeApplied = true;
      plot.growth += 0.2;
      if (plot.growth > 1) plot.growth = 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Farm Plots")),
      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: widget.farmer.plots.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3, crossAxisSpacing: 12, mainAxisSpacing: 12),
        itemBuilder: (context, index) {
          final plot = widget.farmer.plots[index];
          return GestureDetector(
            onTap: () => applyEcoPractice(plot),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 500),
              decoration: BoxDecoration(
                color: plot.ecoPracticeApplied ? Colors.green[400] : Colors.brown[300],
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.brown[700]!, width: 2),
              ),
              child: Center(
                  child: Text(
                    "${(plot.growth * 100).round()}%",
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  )),
            ),
          );
        },
      ),
    );
  }
}

// ------------------------ QUEST SCREEN ------------------------
class QuestScreen extends StatelessWidget {
  final FarmerData farmer;
  const QuestScreen({required this.farmer, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Quests")),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: farmer.tasks.length,
        itemBuilder: (context, index) {
          final task = farmer.tasks[index];
          return Card(
            child: ListTile(
              title: Text(task.name),
              trailing: Icon(task.completed ? Icons.check_circle : Icons.pending),
            ),
          );
        },
      ),
    );
  }
}

// ------------------------ REWARD SCREEN ------------------------
class RewardScreen extends StatelessWidget {
  final FarmerData farmer;
  const RewardScreen({required this.farmer, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Rewards / Badges")),
      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: farmer.badges.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12),
        itemBuilder: (context, index) {
          final badge = farmer.badges[index];
          return Card(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Lottie.asset(badge.animationAsset, height: 80, repeat: badge.unlocked),
                Text(badge.name),
                Text(badge.unlocked ? "Unlocked" : "Locked")
              ],
            ),
          );
        },
      ),
    );
  }
}
