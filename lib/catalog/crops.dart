import 'package:flutter/material.dart';

class CropsPage extends StatefulWidget {
  const CropsPage({super.key});

  @override
  State<CropsPage> createState() => _CropsPageState();
}

class _CropsPageState extends State<CropsPage> {
  String searchQuery = "";
  String selectedSeason = "All";
  late TextEditingController myController;

  final List<Map<String, dynamic>> crops = [
    {
      "name": "Wheat",
      "image": "assets/images/wheat.jpg",
      "season": "Rabi",
      "climate": "Cool, dry climate; 10–25°C",
      "soil": "Well-drained loamy or clay soil",
      "uses": "Bread, chapati, pasta, cereals, fodder",
      "marketValue": "₹2,200 – ₹2,600/quintal",
      "fertilizer": "Nitrogen, Phosphorus, Potassium",
      "water": "Irrigate every 20–25 days",
      "regions": "Punjab, Haryana, UP, MP, Rajasthan",
      "yield": "30–35 quintals/acre",
      "tips": "Use certified seeds, avoid waterlogging."
    },
    {
      "name": "Rice",
      "image": "assets/images/rice.jpeg",
      "season": "Kharif",
      "climate": "Hot & humid; 20–35°C, high rainfall",
      "soil": "Clayey soil with good water retention",
      "uses": "Staple food, rice bran oil, livestock feed",
      "marketValue": "₹1,800 – ₹2,200/quintal",
      "fertilizer": "Urea, DAP in split doses",
      "water": "Continuous flooding 5cm depth",
      "regions": "West Bengal, Bihar, Punjab, Andhra, TN",
      "yield": "25–30 quintals/acre",
      "tips": "Maintain standing water, timely transplanting."
    },
    {
      "name": "Maize",
      "image": "assets/images/maize.jpeg",
      "season": "Kharif & Rabi",
      "climate": "Warm climate; 18–27°C",
      "soil": "Fertile, well-drained alluvial soil",
      "uses": "Food, fodder, starch, ethanol, oil",
      "marketValue": "₹1,500 – ₹1,700/quintal",
      "fertilizer": "NPK fertilizers with zinc",
      "water": "Irrigate every 10–12 days",
      "regions": "Karnataka, Bihar, UP, MP, Andhra",
      "yield": "20–25 quintals/acre",
      "tips": "Avoid water stagnation, timely weeding."
    },
    {
      "name": "Sugarcane",
      "image": "assets/images/sugarcane.webp",
      "season": "Annual (12–18 months)",
      "climate": "Tropical; 20–35°C",
      "soil": "Deep, rich loamy soil with good drainage",
      "uses": "Sugar, jaggery, ethanol, fodder",
      "marketValue": "₹280 – ₹310/quintal (state-wise)",
      "fertilizer": "High nitrogen + organic manure",
      "water": "Frequent irrigation (8–10 days)",
      "regions": "UP, Maharashtra, Karnataka, Bihar",
      "yield": "40–50 tons/acre",
      "tips": "Apply trash mulching, proper ratooning."
    },
    {
      "name": "Cotton",
      "image": "assets/images/cotton.webp",
      "season": "Kharif",
      "climate": "Hot & dry; 20–35°C",
      "soil": "Black cotton soil (regur)",
      "uses": "Textiles, oil, seed cake for fodder",
      "marketValue": "₹6,000 – ₹7,000/quintal",
      "fertilizer": "NPK with micronutrients",
      "water": "Irrigate every 15–20 days",
      "regions": "Maharashtra, Gujarat, Telangana, Punjab",
      "yield": "8–10 quintals/acre",
      "tips": "Use Bt cotton seeds, manage bollworms."
    },
  ];

  @override
  void initState() {
    super.initState();
    myController = TextEditingController(); // ✅ initialize here
  }

  @override
  void dispose() {
    myController.dispose(); // ✅ dispose to avoid memory leaks
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filteredCrops = crops.where((crop) {
      final matchesSearch = crop["name"]
          .toString()
          .toLowerCase()
          .contains(searchQuery.toLowerCase());
      final matchesSeason =
      (selectedSeason == "All" || crop["season"].contains(selectedSeason));
      return matchesSearch && matchesSeason;
    }).toList();

    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        title: const Text("🌾 Explore Crops"),
        backgroundColor: Colors.green.shade800,
        centerTitle: true,
        elevation: 6,
      ),
      body: Column(
        children: [
          // 🔎 Search bar
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              controller: myController,style: TextStyle(color: Colors.black),
              decoration: InputDecoration(
                hintText: "Search crops...",
                prefixIcon: const Icon(Icons.search, color: Colors.green),
                filled: true,
                fillColor: Colors.green.shade50,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25),
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: (value) {
                setState(() => searchQuery = value);
              },
            ),
          ),
          // 🔽 Filter dropdown
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: DropdownButtonFormField<String>(
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.green.shade50,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25),
                  borderSide: BorderSide.none,
                ),
              ),
              value: selectedSeason,
              items: const [
                DropdownMenuItem(value: "All", child: Text("All Seasons")),
                DropdownMenuItem(value: "Kharif", child: Text("Kharif")),
                DropdownMenuItem(value: "Rabi", child: Text("Rabi")),
              ],
              onChanged: (value) {
                setState(() => selectedSeason = value!);
              },
            ),
          ),
          const SizedBox(height: 10),
          // 🃏 Crop cards
          Expanded(
            child: ListView.builder(
              itemCount: filteredCrops.length,
              itemBuilder: (context, index) {
                final crop = filteredCrops[index];
                return Card(
                  margin: const EdgeInsets.all(16),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20)),
                  elevation: 8,
                  shadowColor: Colors.green.shade200,
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      gradient: LinearGradient(
                        colors: [Colors.green.shade50, Colors.green.shade100],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    child: ExpansionTile(
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.asset(
                          crop["image"],
                          width: 60,
                          height: 60,
                          fit: BoxFit.cover,
                        ),
                      ),
                      title: Text(
                        crop["name"],
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.green.shade900,
                        ),
                      ),
                      childrenPadding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 10),
                      children: [
                        _buildDetailCard("📅 Season", crop["season"]),
                        _buildDetailCard("🌦️ Climate", crop["climate"]),
                        _buildDetailCard("🌍 Soil", crop["soil"]),
                        _buildDetailCard("🌿 Fertilizer", crop["fertilizer"]),
                        _buildDetailCard("💧 Water Needs", crop["water"]),
                        _buildDetailCard("🧑‍🌾 Regions", crop["regions"]),
                        _buildDetailCard("📈 Yield", crop["yield"]),
                        _buildDetailCard("🍽️ Uses", crop["uses"]),
                        _buildDetailCard("💰 Market Value", crop["marketValue"]),
                        _buildDetailCard("💡 Tips", crop["tips"]),
                        const SizedBox(height: 10),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailCard(String title, String value) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.green.withOpacity(0.2),
            blurRadius: 6,
            offset: const Offset(0, 3),
          )
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("$title: ",
              style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                  color: Colors.black87)),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 14, color: Colors.black87),
            ),
          ),
        ],
      ),
    );
  }
}
