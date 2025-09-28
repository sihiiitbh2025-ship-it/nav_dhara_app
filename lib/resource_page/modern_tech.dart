import 'package:flutter/material.dart';

class ModernTechniquesPage extends StatelessWidget {
  const ModernTechniquesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final techniques = [
      {
        "title": "Precision Farming",
        "desc":
        "Uses GPS, GIS, drones, and sensors to optimize resources & increase yield.",
        "image": "https://img.icons8.com/color/96/000000/drone.png",
        "navigate":"/precision_farming"
      },
      {
        "title": "Drip Irrigation & Micro-Irrigation",
        "desc":
        "Water supplied directly to roots drop by drop. Saves 60–70% water.",
        "image": "https://img.icons8.com/color/96/000000/watering-can.png",
        "navigate":"/drip_irigation"
      },
      {
        "title": "Hydroponics & Aeroponics",
        "desc":
        "Grow crops without soil using nutrient water or mist. High yield in small areas.",
        "image": "https://img.icons8.com/color/96/000000/plant-under-sun.png",
        "navigate":"/hydroponics"
      },
      {
        "title": "Organic & Natural Farming",
        "desc":
        "Avoids chemicals. Uses compost, bio-fertilizers, neem pesticides for sustainability.",
        "image": "https://img.icons8.com/color/96/000000/organic-food.png",
        "navigate":"/organic_farming"
      },
      {
        "title": "Agroforestry",
        "desc":
        "Integrates trees + crops + livestock. Improves soil & diversifies income.",
        "image": "https://img.icons8.com/color/96/000000/deciduous-tree.png",
        "navigate":"/agroforestry"
      },
      {
        "title": "Conservation Agriculture",
        "desc":
        "Minimal tillage, crop rotation & cover crops to maintain soil health.",
        "image": "https://img.icons8.com/color/96/000000/soil.png",
        "navigate":"/conservation"
      },
      {
        "title": "Smart / Digital Farming",
        "desc":
        "IoT sensors, apps, weather & market alerts help monitor remotely.",
        "image": "https://img.icons8.com/color/96/000000/smartphone.png",
        "navigate":"/precision_farming"
      },
      {
        "title": "Vertical Farming",
        "desc":
        "Growing crops in stacked layers with artificial lights. Saves land & water.",
        "image": "https://img.icons8.com/color/96/000000/skyscrapers.png",
        "navigate":"/precision_farming"
      },
      {
        "title": "Integrated Pest Management",
        "desc":
        "Combines biological control, resistant varieties, & minimal pesticides.",
        "image": "https://img.icons8.com/color/96/000000/bug.png",
        "navigate":"/precision_farming"
      },
      {
        "title": "Improved Seeds & Varieties",
        "desc":
        "Hybrid, high-yield, drought & pest-resistant crops for better resilience.",
        "image": "",//"https://sdmntpraustraliaeast.oaiusercontent.com/files/00000000-8d78-61fa-a2f8-ba6fb6cb3a7b/raw?se=2025-08-31T14%3A31%3A19Z&sp=r&sv=2024-08-04&sr=b&scid=4f0a61bd-20a4-5c2c-a363-705b798b852c&skoid=cb94e22a-e3df-4e6a-9e17-1696f40fa435&sktid=a48cca56-e6da-484e-a814-9c849652bcb3&skt=2025-08-30T20%3A46%3A08Z&ske=2025-08-31T20%3A46%3A08Z&sks=b&skv=2024-08-04&sig=BjV%2BmizAK3C%2BflRoG31wVrZw2l0KI0x05gudkjrq/ok%3D",
        "navigate":"/precision_farming"
      },
      {
        "title": "Mechanization & Drones",
        "desc":
        "Tractors, harvesters, drones for spraying & monitoring save labor & cost.",
        "image": "https://img.icons8.com/color/96/000000/tractor.png",
        "navigate":"/precision_farming"
      },
      {
        "title": "Climate-Smart Agriculture",
        "desc":
        "Flood-resistant crops, crop insurance, low-carbon practices for climate resilience.",
        "image": "https://img.icons8.com/color/96/000000/partly-cloudy-day.png",
        "navigate":"/precision_farming"
      },
      {
        "title": "Aquaponics",
        "desc":
        "Fish farming + hydroponics. Fish waste fertilizes plants, plants clean water.",
        "image": "https://img.icons8.com/color/96/000000/fish.png",
        "navigate":"/precision_farming"
      },
      {
        "title": "Post-Harvest Technology",
        "desc":
        "Cold storage, solar dryers, packaging & supply chain apps reduce losses.",
        "image": "https://img.icons8.com/color/96/000000/warehouse.png",
        "navigate":"/precision_farming"
      },
      {
        "title": "Renewable Energy in Farming",
        "desc":
        "Solar pumps, biogas, wind energy reduce costs & support sustainability.",
        "image": "https://img.icons8.com/color/96/000000/solar-panel.png",
        "navigate":"/precision_farming"
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("🌱 Modern Agricultural Techniques"),
        backgroundColor: Colors.green.shade700,
        elevation: 6,
      ),
      backgroundColor: Colors.green.shade50,
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: techniques.length,
        itemBuilder: (context, index) {
          final item = techniques[index];
          return GestureDetector(
            onTap: () {
              Navigator.pushNamed(context, item["navigate"]!);
            },
            child: Card(
              margin: const EdgeInsets.symmetric(vertical: 10),
              elevation: 6,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.green.shade100, Colors.green.shade50],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                padding: const EdgeInsets.all(16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // image inside a rounded box
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.green.withOpacity(0.2),
                            blurRadius: 6,
                            offset: const Offset(2, 4),
                          ),
                        ],
                      ),
                      child: Image.network(item["image"]!,
                          width: 60, height: 60, fit: BoxFit.contain),
                    ),
                    const SizedBox(width: 16),
                    // Expanded text (prevents overflow!)
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(item["title"]!,
                              style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black87)),
                          const SizedBox(height: 6),
                          Text(item["desc"]!,
                              style: TextStyle(
                                color: Colors.grey.shade800,
                                fontSize: 14,
                                height: 1.4,
                              )),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
