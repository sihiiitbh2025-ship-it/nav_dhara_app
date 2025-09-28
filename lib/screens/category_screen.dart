import 'package:flutter/material.dart';
import 'package:my_business_app/pages/task_page.dart';

import '../pages/training_page.dart';
import 'community.dart';
import 'home_screen.dart';

class CategoryScreen extends StatefulWidget {
  final int initialIndex;
  const CategoryScreen({super.key, required this.initialIndex});

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  int _selectedIndex = 0;
  final List _widgetOptions = [
    HomeScreen(initialIndex: 0,),
    SizedBox(),
    TaskPage(initialIndex: 2),
    TrainingScreen(initialIndex: 3,),
    CommunityPage(initialIndex: 4,),
  ];



  @override
  void initState(){
    super.initState();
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


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      appBar: AppBar(
        backgroundColor: const Color(0xFF35752F),
        title: const Text(
          "Categories",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
        centerTitle: true,
        elevation: 4,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(16)),
        ),
      ),

      // ✅ Direct GridView (no SingleChildScrollView needed)
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: GridView.count(
          crossAxisCount: 2,
          childAspectRatio: 0.85,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          children: [
            buildCategoryCard(context, "assets/images/crops.jpg", "Crops","/crops"),
            buildCategoryCard(context, "assets/images/seed-fertilizers1.jpg",
                "Seeds & Fertilizers","/seeds"),
            buildCategoryCard(
                context, "assets/images/machinery.jpg", "Machinery & Tools","/machines"),
            buildCategoryCard(
                context, "assets/images/weather1.jpg", "Weather","/weather"),
            buildCategoryCard(
                context, "assets/images/market1.webp", "Market Prices","/market"),
            buildCategoryCard(
                context, "assets/images/pesticides.jpg", "Pests & Diseases","/diseases"),
            buildCategoryCard(
                context, "assets/images/scheme_3.jpeg", "Government Schemes","/schemes"),
            buildCategoryCard(
                context, "assets/images/buysell.jpeg", "Buy / Sell","/trade"),
          ],
        ),
      ),

      // ✅ Proper Bottom Navigation Bar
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

  // ✅ Category Card Widget
  Widget buildCategoryCard(BuildContext context, String image, String title,String page) {
    return InkWell(
      onTap: () {
        Navigator.pushNamed(context, page);
      },
      borderRadius: BorderRadius.circular(20),
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        elevation: 6,
        shadowColor: Colors.black26,
        clipBehavior: Clip.hardEdge,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Image.asset(
                image,
                fit: BoxFit.cover,
                width: double.infinity,
              ),
            ),
            Container(
              color: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
              child: Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF14532D),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
