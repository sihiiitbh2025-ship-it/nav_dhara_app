import 'dart:math';
import 'package:flutter/material.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:lottie/lottie.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: DashboardScreen(),
  ));
}

// ------------------------- MODELS -------------------------
class Crop {
  String name;
  int stage; // 0-5
  bool watered;
  bool fertilized;
  bool pest;
  int basePrice;
  String season;
  String image;

  Crop({
    required this.name,
    required this.basePrice,
    required this.season,
    required this.image,
  })  : stage = 0,
        watered = false,
        fertilized = false,
        pest = false;
}

class Animal {
  String name;
  int health;
  int production;
  bool fed;
  bool vaccinated;
  String image;

  Animal({
    required this.name,
    required this.image,
    this.health = 100,
    this.production = 0,
    this.fed = false,
    this.vaccinated = false,
  });
}

class Plot {
  Crop? crop;
  bool unlocked;
  Plot({this.crop, this.unlocked = false});
}

class Task {
  String name;
  bool completed;
  int rewardPoints;
  Task({required this.name, this.completed = false, this.rewardPoints = 10});
}

class FarmData {
  int day;
  int money;
  int water;
  int fertilizer;
  List<Plot> plots;
  List<Animal> animals;
  List<Task> tasks;

  FarmData({
    this.day = 1,
    this.money = 5000,
    this.water = 5,
    this.fertilizer = 2,
    required this.plots,
    required this.animals,
    required this.tasks,
  });
}

// ------------------------- DASHBOARD -------------------------
class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen>
    with SingleTickerProviderStateMixin {
  late FarmData farm;
  late AnimationController _sunController;
  double sunX = -0.2;
  String weather = "Sunny";
  final Random random = Random();

  @override
  void initState() {
    super.initState();
    farm = FarmData(
      plots: List.generate(6, (index) => Plot(unlocked: index == 0)),
      animals: [
        Animal(name: "Cow", image: "assets/cow.png", production: 5),
        Animal(name: "Chicken", image: "assets/chicken.png", production: 3),
      ],
      tasks: [
        Task(name: "Water crops"),
        Task(name: "Fertilize crops"),
        Task(name: "Feed livestock"),
        Task(name: "Harvest crops"),
      ],
    );

    loadData();

    _sunController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 60),
    )..addListener(() {
        setState(() {
          sunX = _sunController.value * 2 - 0.2;
        });
      });
    _sunController.repeat();
  }

  void loadData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      farm.money = prefs.getInt("money") ?? farm.money;
      farm.day = prefs.getInt("day") ?? farm.day;
    });
  }

  void saveData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setInt("money", farm.money);
    await prefs.setInt("day", farm.day);
  }

  void startDay() {
    setState(() {
      int val = random.nextInt(3);
      weather = val == 0 ? "Sunny" : val == 1 ? "Rainy" : "Dry";
      for (var task in farm.tasks) task.completed = false;

      // Rain auto-watering
      if (weather == "Rainy") {
        for (var plot in farm.plots) {
          if (plot.crop != null) {
            plot.crop!.watered = true;
            plot.crop!.stage += 1;
          }
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.lightBlue[300]!, Colors.green[200]!],
              ),
            ),
          ),
          Positioned(
            left: MediaQuery.of(context).size.width * sunX,
            top: 50,
            child: const Icon(Icons.wb_sunny, size: 60, color: Colors.yellow),
          ),
          if (weather == "Rainy")
            Positioned.fill(
                child: Lottie.asset("assets/rain.json", repeat: true)),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                const SizedBox(height: 60),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    ResourceCard(
                        icon: Icons.attach_money,
                        label: "Money",
                        value: farm.money.toString()),
                    ResourceCard(
                        icon: Icons.water_drop,
                        label: "Water",
                        value: farm.water.toString()),
                    ResourceCard(
                        icon: Icons.grass,
                        label: "Fertilizer",
                        value: farm.fertilizer.toString()),
                  ],
                ),
                const SizedBox(height: 10),
                Expanded(
                  child: ListView.builder(
                    itemCount: farm.tasks.length,
                    itemBuilder: (context, index) {
                      final task = farm.tasks[index];
                      return CheckboxListTile(
                        title: Text(task.name),
                        value: task.completed,
                        onChanged: (val) {
                          setState(() {
                            task.completed = val ?? false;
                            if (val == true) farm.money += task.rewardPoints;
                          });
                        },
                      );
                    },
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => FarmScreen(farm: farm)));
                        },
                        child: const Text("Farm")),
                    ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) =>
                                      LivestockScreen(farm: farm)));
                        },
                        child: const Text("Livestock")),
                    ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => MarketScreen(farm: farm)));
                        },
                        child: const Text("Market")),
                    ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) =>
                                      StatisticsScreen(farm: farm)));
                        },
                        child: const Text("Stats")),
                  ],
                ),
                const SizedBox(height: 10),
                ElevatedButton(
                    onPressed: startDay, child: const Text("Start Day")),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ------------------------- RESOURCE CARD -------------------------
class ResourceCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const ResourceCard(
      {super.key, required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Icon(icon, size: 32, color: Colors.green[800]),
            const SizedBox(height: 4),
            Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
            Text(value, style: const TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}

// ------------------------- FARM SCREEN -------------------------
class FarmScreen extends StatefulWidget {
  final FarmData farm;
  const FarmScreen({required this.farm, super.key});

  @override
  State<FarmScreen> createState() => _FarmScreenState();
}

class _FarmScreenState extends State<FarmScreen> {
  final List<Crop> availableCrops = [
    Crop(
        name: "Wheat",
        basePrice: 200,
        season: "Spring",
        image: "assets/wheat.png"),
    Crop(
        name: "Rice",
        basePrice: 300,
        season: "Monsoon",
        image: "assets/rice.png"),
    Crop(
        name: "Maize",
        basePrice: 180,
        season: "Summer",
        image: "assets/maize.png"),
  ];

  void plantCrop(Plot plot) {
    showModalBottomSheet(
        context: context,
        builder: (_) => SizedBox(
              height: 200,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: availableCrops.length,
                itemBuilder: (context, index) {
                  final crop = availableCrops[index];
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        plot.crop = Crop(
                          name: crop.name,
                          basePrice: crop.basePrice,
                          season: crop.season,
                          image: crop.image,
                        );
                      });
                      Navigator.pop(context);
                    },
                    child: Container(
                      width: 120,
                      margin: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.green[200],
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.green[700]!),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(crop.image, height: 60),
                          const SizedBox(height: 8),
                          Text(crop.name,
                              style:
                                  const TextStyle(fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ));
  }

  void harvestCrop(Plot plot) {
    if (plot.crop != null && plot.crop!.stage >= 5) {
      setState(() {
        widget.farm.money += plot.crop!.basePrice;
        plot.crop = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Farm")),
      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: widget.farm.plots.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3, crossAxisSpacing: 12, mainAxisSpacing: 12),
        itemBuilder: (context, index) {
          final plot = widget.farm.plots[index];
          return GestureDetector(
            onTap: () {
              if (plot.crop == null)
                plantCrop(plot);
              else if (plot.crop!.stage >= 5)
                harvestCrop(plot);
              else
                setState(() {
                  plot.crop!.stage++;
                });
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 500),
              decoration: BoxDecoration(
                color: Colors.brown[300],
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.brown[700]!, width: 2),
              ),
              child: Stack(
                alignment: Alignment.bottomCenter,
                children: [
                  if (plot.crop != null)
                    TweenAnimationBuilder(
                      tween: Tween<double>(begin: 0.2, end: 0.2 + 0.16 * plot.crop!.stage),
                      duration: const Duration(milliseconds: 500),
                      builder: (context, heightFactor, child) {
                        return FractionallySizedBox(
                          heightFactor: heightFactor as double,
                          child: Image.asset(plot.crop!.image, fit: BoxFit.contain),
                        );
                      },
                    ),
                  Positioned(
                      top: 6,
                      left: 6,
                      right: 6,
                      child: Text(plot.crop?.name ?? "Empty",
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                              fontSize: 14, fontWeight: FontWeight.bold))),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

// ------------------------- LIVESTOCK SCREEN -------------------------
class LivestockScreen extends StatefulWidget {
  final FarmData farm;
  const LivestockScreen({required this.farm, super.key});

  @override
  State<LivestockScreen> createState() => _LivestockScreenState();
}

class _LivestockScreenState extends State<LivestockScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Livestock")),
      body: ListView.builder(
        itemCount: widget.farm.animals.length,
        itemBuilder: (context, index) {
          final animal = widget.farm.animals[index];
          return Card(
            child: ListTile(
              leading: Stack(
                alignment: Alignment.center,
                children: [
                  Image.asset(animal.image, height: 50),
                  if (animal.fed)
                    Lottie.asset("assets/heart.json", height: 40, repeat: false),
                  if (!animal.fed && animal.health < 50)
                    Lottie.asset("assets/sad.json", height: 40, repeat: false),
                ],
              ),
              title: Text(animal.name),
              subtitle: LinearPercentIndicator(
                lineHeight: 8,
                percent: animal.health / 100,
                backgroundColor: Colors.red[200],
                progressColor: Colors.green,
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                      onPressed: () {
                        setState(() {
                          if (!animal.fed) {
                            animal.fed = true;
                            animal.health += 10;
                          }
                        });
                      },
                      icon: const Icon(Icons.fastfood)),
                  IconButton(
                      onPressed: () {
                        setState(() {
                          if (!animal.vaccinated) animal.vaccinated = true;
                        });
                      },
                      icon: const Icon(Icons.health_and_safety)),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

// ------------------------- MARKET SCREEN -------------------------
class MarketScreen extends StatefulWidget {
  final FarmData farm;
  const MarketScreen({required this.farm, super.key});

  @override
  State<MarketScreen> createState() => _MarketScreenState();
}

class _MarketScreenState extends State<MarketScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Market")),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.water_drop, color: Colors.blue),
            title: const Text("Buy Water (+1)"),
            trailing: const Text("50\$"),
            onTap: () {
              if (widget.farm.money >= 50) {
                setState(() {
                  widget.farm.money -= 50;
                  widget.farm.water++;
                });
              }
            },
          ),
          ListTile(
            leading: const Icon(Icons.grass, color: Colors.orange),
            title: const Text("Buy Fertilizer (+1)"),
            trailing: const Text("80\$"),
            onTap: () {
              if (widget.farm.money >= 80) {
                setState(() {
                  widget.farm.money -= 80;
                  widget.farm.fertilizer++;
                });
              }
            },
          ),
        ],
      ),
    );
  }
}

// ------------------------- STATISTICS SCREEN -------------------------
class StatisticsScreen extends StatelessWidget {
  final FarmData farm;
  const StatisticsScreen({required this.farm, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Statistics / Rewards")),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Text("Day: ${farm.day}  Money: \$${farm.money}"),
            const SizedBox(height: 12),
            const Text("Rewards Progress"),
            LinearPercentIndicator(
              lineHeight: 14,
              percent: (farm.money % 1000) / 1000,
              progressColor: Colors.amber,
              backgroundColor: Colors.grey[300]!,
              center: Text("${(farm.money % 1000)} / 1000"),
            ),
            const SizedBox(height: 20),
            const Text("Balance Sheet"),
            Expanded(
              child: ListView(
                children: [
                  ListTile(
                      title: const Text("Income"),
                      trailing: Text("\$${farm.money}")),
                  ListTile(title: const Text("Expenses"), trailing: const Text("\$500")),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
