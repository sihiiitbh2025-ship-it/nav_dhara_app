import 'dart:convert';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:my_business_app/catalog/weather.dart';
import 'package:my_business_app/pages/chatbot_page.dart';
import 'package:my_business_app/pages/chatbot_splash.dart';
import 'package:my_business_app/pages/task_page.dart';
import 'package:my_business_app/pages/training_page.dart';
import 'package:my_business_app/screens/community.dart';
import 'package:my_business_app/themes/theme.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../pages/profile_page.dart';
import 'category_screen.dart';
import 'login_screen.dart';
//import 'package:my_business_app/'; // 👈 Add your leaderboard screen import

class HomeScreen extends StatefulWidget {
  final int initialIndex;
  const HomeScreen({super.key, required this.initialIndex});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey();
  Timer? _autoSlideTimer;
  int _selectedIndex = 0;
  double _progress = 0.0;
  int _rewards = 0;

  Future<void> _loadProgress() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _progress = prefs.getDouble("progress") ?? 0.0;
      _rewards = prefs.getInt("rewards") ?? 0;
    });
  }

  final TextEditingController _locationController = TextEditingController();
  String apiKey = "2e608a7af6edf85989dd4782cf1ef70a"; // replace with your key
  Map<String, dynamic>? weatherData;
  Map<String, dynamic>? forecastData;
  bool isLoading = false;

  Future<void> _fetchWeather(String location) async {
    setState(() => isLoading = true);
    try {
      final weatherUrl = Uri.parse(
          "https://api.openweathermap.org/data/2.5/weather?q=$location&appid=$apiKey&units=metric");
      final forecastUrl = Uri.parse(
          "https://api.openweathermap.org/data/2.5/forecast?q=$location&appid=$apiKey&units=metric");

      final weatherRes = await http.get(weatherUrl);
      final forecastRes = await http.get(forecastUrl);

      if (weatherRes.statusCode == 200 && forecastRes.statusCode == 200) {
        setState(() {
          weatherData = json.decode(weatherRes.body);
          forecastData = json.decode(forecastRes.body);
          isLoading = false;
        });
      }
    } catch (e) {
      debugPrint("API Error: $e");
      setState(() => isLoading = false);
    }
  }

  final List _widgetOptions = [
    SizedBox(),
    CategoryScreen(initialIndex: 1),
    TaskPage(initialIndex: 2),
    TrainingScreen(initialIndex: 3),
    CommunityPage(initialIndex: 4),
  ];

  late stt.SpeechToText _speech;
  bool _isListening = false;
  final TextEditingController searchController = TextEditingController();
  final PageController _pageController = PageController();

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.initialIndex;
    _speech = stt.SpeechToText();
    _autoSlideTimer = Timer.periodic(const Duration(seconds: 3), (timer) {
      if (_pageController.hasClients) {
        int nextPage = (_pageController.page!.round() + 1) % 5;
        _pageController.animateToPage(
          nextPage,
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeInOut,
        );
      }
    });
    _loadProgress();
  }

  @override
  void dispose() {
    _autoSlideTimer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  void _onTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
    switch (index) {
      case 0:
        Navigator.pushReplacementNamed(context, "/home",
            arguments: {"index": index});
        break;
      case 1:
        Navigator.pushReplacementNamed(context, "/category",
            arguments: {"index": index});
        break;
      case 2:
        Navigator.pushReplacementNamed(context, "/task",
            arguments: {"index": index});
        break;
      case 3:
        Navigator.pushReplacementNamed(context, "/training",
            arguments: {"index": index});
        break;
      case 4:
        Navigator.pushReplacementNamed(context, "/community",
            arguments: {"index": index});
        break;
    }
  }

  void _listen() async {
    if (!_isListening) {
      bool available = await _speech.initialize(
        onStatus: (val) => debugPrint("onStatus: $val"),
        onError: (val) => debugPrint("onError: $val"),
      );
      if (available) {
        setState(() => _isListening = true);
        _speech.listen(
          onResult: (val) =>
              setState(() => searchController.text = val.recognizedWords),
        );
      }
    } else {
      setState(() => _isListening = false);
      _speech.stop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    void logout(BuildContext context) async {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setBool("isLoggedIn", false);
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (_) => LoginScreen()));
    }

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: theme.colorScheme.surface,
      appBar: AppBar(
        toolbarHeight: 80,
        backgroundColor: theme.primaryColor,
        title: Row(
          children: [
            const CircleAvatar(
              backgroundImage: AssetImage("assets/images/nav_dhara.png"),
              radius: 24,
            ),
            const SizedBox(width: 12),
            Text(
              "NAVDHARA",
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const Spacer(),  // Automatically pushes the icon to the right
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ChatbotSplashScreen()),
                );
              },
              child: const Icon(Icons.smart_toy, color: Colors.white),
            ),
          ],
        ),

        leading: IconButton(
          onPressed: () => _scaffoldKey.currentState?.openDrawer(),
          icon: const Icon(Icons.menu, color: Colors.white),
        ),
      ),
      drawer: _buildDrawer(theme, logout),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onTapped,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Color(0xFFFFFFFF),
        selectedItemColor: theme.colorScheme.primary,
        unselectedItemColor: theme.disabledColor,
        showUnselectedLabels: false,
        showSelectedLabels: true,
        selectedLabelStyle: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 14,
        ),
        unselectedLabelStyle: const TextStyle(fontSize: 12),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
              icon: Icon(Icons.category), label: "Category"),
          BottomNavigationBarItem(icon: Icon(Icons.camera_alt), label: "Tasks"),
          BottomNavigationBarItem(icon: Icon(Icons.school), label: "Training"),
          BottomNavigationBarItem(icon: Icon(Icons.people), label: "Community"),
        ],
      ),
      body: _buildHomeContent(theme),
      floatingActionButton: FloatingActionButton(
        onPressed: _listen,
        backgroundColor: theme.colorScheme.primary,
        child: Icon(
          _isListening ? Icons.mic : Icons.mic_none,
          size: 28,
          color: Colors.white,
        ),
      ),
    );
  }

  // Drawer
  Widget _buildDrawer(ThemeData theme, Function logout) {
    return Drawer(
      child: Container(
        color: theme.scaffoldBackgroundColor,
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [theme.primaryColor, theme.primaryColorDark],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    backgroundImage: const AssetImage("assets/images/profile.jpg"),
                    radius: 40,
                  ),
                  const SizedBox(height: 15),
                  Text(
                    "XYZ Singh Rathore",
                    style: theme.textTheme.titleLarge?.copyWith(
                      color: Theme.of(context).textTheme.bodyLarge!.color,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => ProfilePage()),
                      );
                    },
                    icon: const Icon(Icons.edit, color: Colors.white),
                    label: const Text(
                      "Edit Details",
                      style: TextStyle(color: Colors.white70),
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(vertical: 10),
                children: [
                  _drawerItem(theme, Icons.person, "Profile", () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => ProfilePage()),
                    );
                  }),

                  _drawerItem(theme, Icons.home, "Home", () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => HomeScreen(initialIndex: 0)),
                    );
                  }),

                  _drawerItem(theme, Icons.support_agent, "Help & Support", () {}),

                  _drawerItem(theme, Icons.settings, "Settings", () {}),

                  _drawerItem(theme, Icons.smart_toy, "Chat-Bot", () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => ChatbotSplashScreen()),
                    );
                  }),

                  _drawerItem(theme, Icons.auto_awesome, "Premium Features", () {}),

                  const Divider(thickness: 1, indent: 20, endIndent: 20),

                  ListTile(
                    leading: const Icon(Icons.logout, color: Colors.red),
                    title: const Text(
                      "Logout",
                      style: TextStyle(color: Colors.red),
                    ),
                    onTap: () => logout(context),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _drawerItem(ThemeData theme, IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: theme.primaryColor, size: 28),
      title: Text(
        title,
        style: theme.textTheme.bodyLarge?.copyWith(fontSize: 16),
      ),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      contentPadding: const EdgeInsets.symmetric(horizontal: 20),
      onTap: onTap,
    );
  }


  // Home Content
  Widget _buildHomeContent(ThemeData theme) {
    return SingleChildScrollView(
      padding: const EdgeInsets.only(top: 8),
      child: Column(
        children: [
          // Search
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 28.0),
            child: TextField(
              controller: searchController,
              style: const TextStyle(
                  color: Colors.black, fontWeight: FontWeight.bold),
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                prefixIcon: const Icon(Icons.search, color: Color(0xFF4CAF50)),
                hintText: "Search for products",
              ),
            ),
          ),
          const SizedBox(height: 20),

          // PageView
          SizedBox(
            height: 260,
            child: PageView(
              controller: _pageController,
              children: [
                _farmerProgressCard(), // 👈 Enhanced Farmer Progress
                _weatherSection(),
                _buildSchemeCard("assets/images/scheme.jpg"),
                _buildSchemeCard("assets/images/scheme_1.jpg"),
                _buildSchemeCard("assets/images/scheme_2.jpg"),
              ],
            ),
          ),
          const SizedBox(height: 12),
          SmoothPageIndicator(
            controller: _pageController,
            count: 5,
            effect: const WormEffect(
              activeDotColor: Color(0xFF4CAF50),
              dotHeight: 10,
              dotWidth: 10,
            ),
          ),

          _advisorySection(),
          _marketPriceSection(),
          _upcomingTasks(),
          _learningSection(),
          _communitySection(),
          _quickAccess(),

          const SizedBox(height: 80),
        ],
      ),
    );
  }

  // Farmer Progress Section
  Widget _farmerProgressCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.3),
            blurRadius: 6,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("Farmer Progress",
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF4CAF50))),
              TextButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => LeaderboardPage()),
                  );
                },
                icon: const Icon(Icons.leaderboard, color: Color(0xFF2E7D32)),
                label: const Text("Leaderboard",
                    style: TextStyle(color: Color(0xFF2E7D32))),
              ),
            ],
          ),
          const SizedBox(height: 10),

          // Overall Progress
          LinearPercentIndicator(
            animation: true,
            lineHeight: 20.0,
            animationDuration: 1000,
            percent: _progress,
            center: Text("${(_progress * 100).toStringAsFixed(0)}%"),
            linearStrokeCap: LinearStrokeCap.roundAll,
            progressColor: const Color(0xFF4CAF50),
            backgroundColor: Colors.grey[300],
          ),
          const SizedBox(height: 14),

          // Multiple Indicators
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _circularProgress("Tasks", 0.7, Colors.orange),
              _circularProgress("Training", 0.5, Colors.blue),
              _circularProgress("Rewards", _rewards / 100, Colors.purple),
            ],
          ),
        ],
      ),
    );
  }

  Widget _circularProgress(String title, double percent, Color color) {
    return Column(
      children: [
        CircularPercentIndicator(
          radius: 40.0,
          lineWidth: 6.0,
          percent: percent.clamp(0.0, 1.0),
          center: Text("${(percent * 100).round()}%"),
          progressColor: color,
          backgroundColor: Colors.grey.shade300,
          circularStrokeCap: CircularStrokeCap.round,
        ),
        const SizedBox(height: 6),
        Text(title,
            style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.black)),
      ],
    );
  }

  Widget _weatherSection() {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => AdvancedWeatherPage()),
      ),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.3),
              blurRadius: 6,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: const [
                Icon(Icons.cloud, color: Color(0xFF4CAF50)),
                SizedBox(width: 8),
                Text(
                  "Weather Conditions",
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2E7D32)),
                ),
              ],
            ),
            const SizedBox(height: 12),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              childAspectRatio: 3.2,
              children: [
                _weatherInfoCard(
                    "Temperature",
                    "${weatherData?["main"]?["temp"] ?? "--"}°C",
                    "assets/images/temp.png",
                    Colors.orange.shade100),
                _weatherInfoCard(
                    "Rain Chances",
                    forecastData != null
                        ? "${(forecastData!["list"][0]["pop"] * 100).round()}%"
                        : "N/A",
                    "assets/images/rain.png",
                    Colors.blue.shade100),
                _weatherInfoCard(
                    "Humidity",
                    "${weatherData?["main"]?["humidity"] ?? "--"}%",
                    "assets/images/humidity.png",
                    Colors.green.shade100),
                _weatherInfoCard(
                    "Wind",
                    "${weatherData?["wind"]?["speed"] ?? "--"} m/s",
                    "assets/images/wind.jpg",
                    Colors.teal.shade100),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _weatherInfoCard(
      String title, String value, String img, Color bgColor) {
    return Container(
      margin: const EdgeInsets.all(6),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Image.asset(img, height: 28, width: 28, fit: BoxFit.cover),
          const SizedBox(width: 8),
          Expanded(
            child: Text("$title: $value",
                style:
                    const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }
}

Widget _buildSchemeCard(String imagePath) {
  return Container(
    margin: const EdgeInsets.symmetric(horizontal: 12),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(16),
      image: DecorationImage(image: AssetImage(imagePath), fit: BoxFit.cover),
    ),
  );
}

Widget _advisorySection() => Padding(
      padding: const EdgeInsets.all(12.0),
      child: Card(
        color: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 4,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text("🌾 Crop & Soil Advisory",
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF4CAF50))),
              SizedBox(height: 12),
              Text("✅ Recommended: Sow wheat next week"),
              Text("💧 Irrigate on Sunday morning"),
              Text("🌱 Apply organic fertilizer after 10 days"),
            ],
          ),
        ),
      ),
    );
Widget _marketPriceSection() => Padding(
      padding: const EdgeInsets.all(12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("💰 Market Prices (Mandi Rates)",
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF4CAF50))),
          const SizedBox(height: 12),
          SizedBox(
            height: 120,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                _buildPriceCard("Wheat", "₹2200/qtl"),
                _buildPriceCard("Rice", "₹3000/qtl"),
                _buildPriceCard("Maize", "₹1800/qtl"),
              ],
            ),
          ),
        ],
      ),
    );
Widget _buildPriceCard(String crop, String price) {
  return Container(
    margin: const EdgeInsets.symmetric(horizontal: 8),
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      boxShadow: [
        BoxShadow(
          color: Colors.grey.withOpacity(0.3),
          blurRadius: 5,
          spreadRadius: 2,
        ),
      ],
    ),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(crop,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 6),
        Text(price, style: const TextStyle(color: Colors.green)),
      ],
    ),
  );
}

Widget _upcomingTasks() => Padding(
      padding: const EdgeInsets.all(12.0),
      child: Card(
        color: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 4,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text("📌 Upcoming Tasks",
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF4CAF50))),
              SizedBox(height: 12),
              Text("✔ Fertilizer spraying - 10th Sep"),
              Text("✔ Harvesting - 15th Sep"),
            ],
          ),
        ),
      ),
    ); // Learning Section Widget _learningSection() => Padding( padding: const EdgeInsets.all(12.0), child: Column( crossAxisAlignment: CrossAxisAlignment.start, children: [ const Text("🎓 Learning Resources", style: TextStyle( fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF4CAF50))), const SizedBox(height: 12), SizedBox( height: 140, child: ListView( scrollDirection: Axis.horizontal, children: [ _buildLearningCard( "Soil Health", "assets/images/soil.jpg"), _buildLearningCard( "Irrigation", "assets/images/irrigation.jpg"), _buildLearningCard( "Modern Farming", "assets/images/farm.jpg"), ], ), ), ], ), ); Widget _buildLearningCard(String title, String imgPath) { return Container( width: 160, margin: const EdgeInsets.symmetric(horizontal: 8), decoration: BoxDecoration( borderRadius: BorderRadius.circular(12), image: DecorationImage(image: AssetImage(imgPath), fit: BoxFit.cover), ), child: Container( alignment: Alignment.bottomCenter, decoration: BoxDecoration( borderRadius: BorderRadius.circular(12), gradient: LinearGradient( colors: [Colors.black54, Colors.transparent], begin: Alignment.bottomCenter, end: Alignment.topCenter, ), ), child: Padding( padding: const EdgeInsets.all(8.0), child: Text(title, style: const TextStyle( color: Colors.white, fontWeight: FontWeight.bold)), ), ), ); } // Community Section Widget _communitySection() => Padding( padding: const EdgeInsets.all(12.0), child: Card( color: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)), elevation: 4, child: Padding( padding: const EdgeInsets.all(16.0), child: Column( crossAxisAlignment: CrossAxisAlignment.start, children: const [ Text("👥 Community", style: TextStyle( fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF4CAF50))), SizedBox(height: 12), Text("💬 Join discussions with other farmers"), Text("🤝 Share and learn best practices"), ], ), ), ), ); // Quick Access Widget _quickAccess() => Padding( padding: const EdgeInsets.all(12.0), child: Column( crossAxisAlignment: CrossAxisAlignment.start, children: [ const Text("⚡ Quick Access", style: TextStyle( fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF4CAF50))), const SizedBox(height: 12), Row( mainAxisAlignment: MainAxisAlignment.spaceAround, children: [ _quickAccessIcon(Icons.cloud, "Weather", Colors.blue), _quickAccessIcon(Icons.school, "Learning", Colors.green), _quickAccessIcon(Icons.store, "Mandi", Colors.orange), ], ), ], ), ); Widget _quickAccessIcon(IconData icon, String label, Color color) { return Column( children: [ CircleAvatar( backgroundColor: color.withOpacity(0.2), child: Icon(icon, color: color), ), const SizedBox(height: 6), Text(label, style: const TextStyle(fontWeight: FontWeight.bold)), ], ); }
Widget _learningSection() => Padding(
      padding: const EdgeInsets.all(12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("🎓 Learning Resources",
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF4CAF50))),
          const SizedBox(height: 12),
          SizedBox(
            height: 140,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                _buildLearningCard("Soil Health", "assets/images/soil.webp"),
                _buildLearningCard(
                    "Irrigation", "assets/images/irrigation.png"),
                _buildLearningCard("Modern Farming", "assets/images/farm1.jpeg"),
              ],
            ),
          ),
        ],
      ),
    );
Widget _buildLearningCard(String title, String imgPath) {
  return Container(
    width: 160,
    margin: const EdgeInsets.symmetric(horizontal: 8),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(12),
      image: DecorationImage(image: AssetImage(imgPath), fit: BoxFit.cover),
    ),
    child: Container(
      alignment: Alignment.bottomCenter,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        gradient: LinearGradient(
          colors: [Colors.black54, Colors.transparent],
          begin: Alignment.bottomCenter,
          end: Alignment.topCenter,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Text(title,
            style: const TextStyle(
                color: Colors.white, fontWeight: FontWeight.bold)),
      ),
    ),
  );
}

Widget _communitySection() => Padding(
      padding: const EdgeInsets.all(12.0),
      child: Card(
        color: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 4,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text("👥 Community",
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF4CAF50))),
              SizedBox(height: 12),
              Text("💬 Join discussions with other farmers"),
              Text("🤝 Share and learn best practices"),
            ],
          ),
        ),
      ),
    );
Widget _quickAccess() => Padding(
      padding: const EdgeInsets.all(12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("⚡ Quick Access",
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF4CAF50))),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _quickAccessIcon(Icons.cloud, "Weather", Colors.blue),
              _quickAccessIcon(Icons.school, "Learning", Colors.green),
              _quickAccessIcon(Icons.store, "Mandi", Colors.orange),
            ],
          ),
        ],
      ),
    );
Widget _quickAccessIcon(IconData icon, String label, Color color) {
  return Column(
    children: [
      CircleAvatar(
        backgroundColor: color.withOpacity(0.2),
        child: Icon(icon, color: color),
      ),
      const SizedBox(height: 6),
      Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
    ],
  );
}
