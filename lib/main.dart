import 'package:flutter/material.dart';
import 'package:my_business_app/catalog/crops.dart';
import 'package:my_business_app/catalog/machinery.dart';
import 'package:my_business_app/catalog/market.dart';
import 'package:my_business_app/catalog/schemes.dart';
import 'package:my_business_app/catalog/trade.dart';
import 'package:my_business_app/catalog/weather.dart';
import 'package:my_business_app/modern_tech/agroforestry.dart';
import 'package:my_business_app/modern_tech/conservation.dart';
import 'package:my_business_app/modern_tech/drip_irrigation.dart';
import 'package:my_business_app/modern_tech/hydroponics.dart';
import 'package:my_business_app/modern_tech/organic_farming.dart';
import 'package:my_business_app/modern_tech/precision_farming.dart';
import 'package:my_business_app/pages/Simulator.dart';
import 'package:my_business_app/pages/chatbot_page.dart';
import 'package:my_business_app/pages/chatbot_splash.dart';
import 'package:my_business_app/pages/farmer_progress_page.dart';
import 'package:my_business_app/pages/profile_page.dart';
import 'package:my_business_app/pages/task_page.dart';
import 'package:my_business_app/pages/training_page.dart';
import 'package:my_business_app/resource_page/modern_tech.dart';
import 'package:my_business_app/screens/category_screen.dart';
import 'package:my_business_app/screens/community.dart';
import 'package:my_business_app/screens/game.dart';
import 'package:my_business_app/screens/home_screen.dart';
import 'package:my_business_app/screens/splash_screen.dart';
import 'package:my_business_app/themes/theme.dart';

import 'catalog/ecommerce.dart';
import 'catalog/seeds.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // Light Theme
      theme: ThemeData(
        brightness: Brightness.light,
        primarySwatch: Colors.green,
        scaffoldBackgroundColor: Colors.grey.shade100,
        cardColor: Colors.white,
          textTheme: TextTheme(
            bodyLarge: TextStyle(color: Colors.black),      // Light theme
            //bodyLarge: TextStyle(color: Colors.white),      // Dark theme
          ),
      ),

      // Dark Theme
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.green,
        scaffoldBackgroundColor: Colors.black,
        cardColor: Colors.grey.shade900,
          textTheme: TextTheme(
            //bodyLarge: TextStyle(color: Colors.black),      // Light theme
            bodyLarge: TextStyle(color: Colors.white),      // Dark theme
          ),
      ),

      // Follow system setting (Auto switch light/dark)
      themeMode: ThemeMode.system,
      home: SplashScreen(),
      routes: {
        // "/videos": (context) => const PlaceholderPage(title: "🎥 Training Videos"),
        // "/tips": (context) => const PlaceholderPage(title: "🌟 Quick Tips"),
        // "/magazines": (context) => const PlaceholderPage(title: "📖 Research Magazines"),
        // "/schemes": (context) => const PlaceholderPage(title: "🏛️ Govt Schemes"),
        "/home": (context) => HomeScreen(initialIndex: 0,),
        "/category": (context) => CategoryScreen(initialIndex: 1,),
        "/task" : (context) => TaskPage(initialIndex: 2,),
        "/training": (context) => TrainingScreen(initialIndex: 3,),
        "/community": (context) => CommunityPage(initialIndex: 4,),
        "/techniques": (context) => ModernTechniquesPage(),
        "/precision_farming":(context) => PrecisionFarmingPage(),
        "/drip_irigation": (context) => DripIrrigationPage(),
        "/hydroponics": (context) => HydroponicsPage(),
        "/organic_farming": (context) => OrganicFarmingPage(),
        "/agroforestry": (context) => AgroforestryPage(),
        "/conservation": (context) => ConservationAgriPage(),
        "/crops": (context) => CropsPage(),
        "/schemes": (context) => SchemesPage(),
        "/machines" : (context) => MachinesPage(),
        "/market": (context) => MarketPage(),
        "/seeds": (context) => SeedsPage(),
        "/trade": (context) => TradePage(),
        "/weather": (context) => AdvancedWeatherPage(),
        "/rice_simulator": (context) => RiceSimulatorPage(),
        "/chatbotScreen": (context) => ChatBotScreen(),
        // "/irrigation": (context) => const PlaceholderPage(title: "💧 Irrigation Methods"),
        // "/pest": (context) => const PlaceholderPage(title: "🐛 Pest Management"),
        // "/market": (context) => const PlaceholderPage(title: "📊 Market Prices"),
      },
      //  home: const SignUpScreen(),
      //home: const HomeScreen (),
    );
  }
}
