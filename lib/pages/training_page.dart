import 'package:flutter/material.dart';
import 'package:my_business_app/pages/task_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../screens/category_screen.dart';
import '../screens/community.dart';
import '../screens/home_screen.dart';
import '../train/forum.dart';
import '../train/learn.dart';
import '../train/quiz.dart';
import '../train/settings.dart';

class TrainingScreen extends StatefulWidget {
  final int initialIndex;
  const TrainingScreen({super.key, required this.initialIndex});


  @override
  State<TrainingScreen> createState() => _TrainingScreenState();
}

class _TrainingScreenState extends State<TrainingScreen> {
  int _selectedIndex = 0;
  int _select = 0;
  String _language = "English";
  List<String> badges = [];
  final List _widgetOptions = [
    HomeScreen(initialIndex: 0,),
    CategoryScreen(initialIndex: 1,),
    TaskPage(initialIndex: 2,),
    SizedBox(),
    CommunityPage(initialIndex: 4,),
  ];

  @override
  void initState() {
    super.initState();
    _loadPreferences();
    _selectedIndex = widget.initialIndex;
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

  final List<String> _menuItems = ["Learn", "Quiz", "Forum", "Settings"];

  Future<void> _loadPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      badges = prefs.getStringList("badges") ?? [];
      _language = prefs.getString("language") ?? "English";
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> _pages = [
      LearnPage(),
      QuizPage(badges: badges),
      ForumPage(),
      SettingsPage(
        language: _language,
        badges: badges,
        onLanguageChange: (lang) async {
          final prefs = await SharedPreferences.getInstance();
          await prefs.setString("language", lang);
          setState(() {
            _language = lang;
          });
        },
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("📚 Farmer Learning Hub"),
        backgroundColor: const Color(0xFF4CAF50),
        centerTitle: true,
        actions: [
          DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              dropdownColor: Colors.white,
              value: _menuItems[_select],
              icon: const Icon(Icons.arrow_drop_down, color: Colors.black),
              items: _menuItems.map((String item) {
                return DropdownMenuItem<String>(
                  value: item,
                  child: Text(item, style: const TextStyle(color: Color(0xFF242729),fontSize: 10)),
                );
              }).toList(),
              onChanged: (String? newValue) {
                setState(() {
                  _select = _menuItems.indexOf(newValue!);
                });
              },
            ),
          ),
        ],
      ),
      body: _pages[_select],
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
