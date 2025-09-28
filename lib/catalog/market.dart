import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:fl_chart/fl_chart.dart';

// --- Data Models ---
enum MarketCategory { crops, fertilizers, machinery }

extension MarketCategoryExtension on MarketCategory {
  String get displayName {
    switch (this) {
      case MarketCategory.crops:
        return 'Crops';
      case MarketCategory.fertilizers:
        return 'Fertilizers';
      case MarketCategory.machinery:
        return 'Machinery';
    }
  }
}

class MarketItem {
  final String name;
  final String unit;
  final double currentPrice;
  final String region;
  final String availability;
  final Map<String, String> suppliers;
  final String tips;
  final List<double> historicalPrices;

  MarketItem({
    required this.name,
    required this.unit,
    required this.currentPrice,
    required this.region,
    required this.availability,
    required this.suppliers,
    required this.tips,
    required this.historicalPrices,
  });

  String get priceRecommendation {
    if (historicalPrices.length < 2) return "Monitor prices";
    return historicalPrices.last > historicalPrices[historicalPrices.length - 2]
        ? "Good time to sell!"
        : "Wait for better price";
  }

  bool isBestTimeToSell() => priceRecommendation.contains("Good");
}

// --- Service ---
class MarketService {
  Future<List<MarketItem>> fetchMarketData(MarketCategory category) async {
    await Future.delayed(const Duration(milliseconds: 300));
    if (category == MarketCategory.crops) {
      return [
        MarketItem(
          name: "Wheat",
          unit: "₹/quintal",
          currentPrice: 2400,
          region: "Punjab, Haryana, Uttar Pradesh",
          availability: "Available in major mandis",
          suppliers: {
            "MandiBazaar": "mailto:contact@mandibazaar.com",
            "Krishi Upaj Mandi": "tel:+911234567890"
          },
          tips: "Best sold during harvest season for higher profit",
          historicalPrices: [2200, 2250, 2300, 2350, 2400],
        ),
        MarketItem(
          name: "Rice",
          unit: "₹/quintal",
          currentPrice: 3100,
          region: "West Bengal, Punjab, Tamil Nadu",
          availability: "Widely available",
          suppliers: {
            "Local Mandi": "tel:+919876543210",
            "State Procurement Center": "mailto:info@spc.gov.in"
          },
          tips: "Check moisture content before selling",
          historicalPrices: [3000, 3050, 3080, 3090, 3100],
        ),
      ];
    } else if (category == MarketCategory.fertilizers) {
      return [
        MarketItem(
          name: "Urea",
          unit: "₹/bag",
          currentPrice: 600,
          region: "All India",
          availability: "Government and private suppliers",
          suppliers: {
            "Fertilizer Corporation": "tel:+911112223334",
            "Local Dealers": "mailto:dealers@fertcorp.com"
          },
          tips: "Use as per soil requirement to avoid wastage",
          historicalPrices: [550, 560, 580, 590, 600],
        ),
        MarketItem(
          name: "DAP",
          unit: "₹/bag",
          currentPrice: 1200,
          region: "All India",
          availability: "Private distributors available",
          suppliers: {
            "Agro Retail Stores": "tel:+919998887776",
            "Online Fertilizer Suppliers": "mailto:sales@agroonline.com"
          },
          tips: "Combine with organic manure for better yield",
          historicalPrices: [1150, 1160, 1180, 1190, 1200],
        ),
      ];
    } else {
      return [
        MarketItem(
          name: "Tractor X2000",
          unit: "₹",
          currentPrice: 750000,
          region: "Punjab, Haryana, Maharashtra",
          availability: "Dealerships and online stores",
          suppliers: {
            "Tractor Official Dealers": "tel:+911122334455",
            "AgriMart Online": "mailto:info@agrimart.com"
          },
          tips: "Check warranty and after-sale service before purchase",
          historicalPrices: [700000, 710000, 720000, 740000, 750000],
        ),
        MarketItem(
          name: "Harvester Mega",
          unit: "₹",
          currentPrice: 1200000,
          region: "All major agricultural states",
          availability: "Available through selected dealers",
          suppliers: {
            "AgriMachinery Co.": "tel:+919911223344",
            "Local Dealers": "mailto:support@agrimach.com"
          },
          tips: "Schedule maintenance before harvest season",
          historicalPrices: [1100000, 1150000, 1180000, 1190000, 1200000],
        ),
      ];
    }
  }
}

// --- Page Widget ---
class MarketPage extends StatefulWidget {
  const MarketPage({super.key});

  @override
  State<MarketPage> createState() => _MarketPageState();
}

class _MarketPageState extends State<MarketPage> {
  final MarketService _marketService = MarketService();
  MarketCategory _selectedCategory = MarketCategory.crops;
  List<MarketItem>? _items;
  bool _isLoading = true;
  String? _selectedStateFilter;

  final List<String> _allStates = [
    "Punjab",
    "Haryana",
    "Uttar Pradesh",
    "West Bengal",
    "Tamil Nadu",
    "Maharashtra"
  ];

  @override
  void initState() {
    super.initState();
    _loadItems();
  }

  Future<void> _loadItems() async {
    setState(() => _isLoading = true);
    final items = await _marketService.fetchMarketData(_selectedCategory);
    setState(() {
      _items = items;
      _isLoading = false;
    });
  }

  Future<void> _openLink(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text("Could not open link.")));
    }
  }

  List<MarketItem> get _filteredItems {
    if (_selectedStateFilter == null || _selectedStateFilter!.isEmpty)
      return _items ?? [];
    return (_items ?? [])
        .where((item) => item.region.contains(_selectedStateFilter!))
        .toList();
  }

  Widget _buildCategorySelector() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: MarketCategory.values.map((cat) {
          final isSelected = _selectedCategory == cat;
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: ChoiceChip(
              label: Text(cat.displayName),
              selected: isSelected,
              onSelected: (_) {
                setState(() {
                  _selectedCategory = cat;
                  _selectedStateFilter = null;
                });
                _loadItems();
              },
              selectedColor: Colors.green.shade700,
              backgroundColor: Colors.green.shade100,
              labelStyle: TextStyle(
                  color: isSelected ? Colors.white : Colors.black87,
                  fontWeight: FontWeight.bold),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildStateFilter() {
    return DropdownButton<String>(
      value: _selectedStateFilter,
      hint: const Text("Filter by state", style: TextStyle(fontSize: 15)),
      items: _allStates
          .map((state) =>
          DropdownMenuItem(value: state, child: Text(state, style: const TextStyle(fontSize: 15))))
          .toList(),
      onChanged: (value) => setState(() => _selectedStateFilter = value),
    );
  }

  Widget _buildSuppliersList(MarketItem item) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: item.suppliers.entries.map((entry) {
        final name = entry.key;
        final contact = entry.value;
        return InkWell(
          onTap: () => _openLink(contact),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 2),
            child: Text("$name (${contact.startsWith('tel:') ? 'Call' : 'Email'})",
                style: const TextStyle(
                    color: Colors.blue,
                    fontSize: 14,
                    decoration: TextDecoration.underline)),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildMarketCard(MarketItem item) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      color: Colors.white,
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          // Inside _buildMarketCard(MarketItem item)
          Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: Colors.green.shade100.withOpacity(0.5), // subtle highlight
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    item.name,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ),
              ),
              if (item.isBestTimeToSell())
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.green.shade700,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Text(
                    "Best time to sell",
                    style: TextStyle(fontSize: 13, color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                ),
            ],
          ),

          const SizedBox(height: 6),
          Text('Current Price: ${item.currentPrice.toStringAsFixed(0)} ${item.unit}',
              style: const TextStyle(fontSize: 15, color: Colors.black87)),
          const SizedBox(height: 4),
          Text('Region: ${item.region}', style: const TextStyle(fontSize: 15, color: Colors.black87)),
          const SizedBox(height: 4),
          Text('Availability: ${item.availability}', style: const TextStyle(fontSize: 15, color: Colors.black87)),
          const SizedBox(height: 4),
          Text('Tips: ${item.tips}', style: const TextStyle(fontStyle: FontStyle.italic, fontSize: 15)),
          const SizedBox(height: 10),
          Text('Price Trend Graph:', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 6),
          SizedBox(height: 180, child: _buildPriceTrendChart(item)),
          const SizedBox(height: 10),
          Text('Price Trend Details:', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 4),
          _buildPriceTrendDetails(item),
          const SizedBox(height: 10),
          Text('Suppliers:', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 4),
          _buildSuppliersList(item),
        ]),
      ),
    );
  }

  Widget _buildPriceTrendChart(MarketItem item) {
    final spots = <FlSpot>[];
    for (int i = 0; i < item.historicalPrices.length; i++) {
      spots.add(FlSpot(i.toDouble(), item.historicalPrices[i]));
    }

    final minY = item.historicalPrices.reduce((a, b) => a < b ? a : b) * 0.95;
    final maxY = item.historicalPrices.reduce((a, b) => a > b ? a : b) * 1.05;

    return LineChart(
      LineChartData(
        minX: 0,
        maxX: (item.historicalPrices.length - 1).toDouble(),
        minY: minY,
        maxY: maxY,
        titlesData: FlTitlesData(
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, meta) {
                return Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text('P${value.toInt() + 1}',
                      style: const TextStyle(
                          fontSize: 14, fontWeight: FontWeight.bold, color: Colors.black87)),
                );
              },
            ),
          ),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 50,
              getTitlesWidget: (value, meta) {
                return Text(value.toStringAsFixed(0),
                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.black87));
              },
              interval: ((maxY - minY) / 4),
            ),
          ),
        ),
        gridData: FlGridData(
          show: true,
          horizontalInterval: (maxY - minY) / 4,
          drawVerticalLine: false,
          getDrawingHorizontalLine: (y) =>
              FlLine(color: Colors.grey.shade300, strokeWidth: 1),
        ),
        borderData: FlBorderData(
          show: true,
          border: Border(
            left: BorderSide(color: Colors.grey.shade600),
            bottom: BorderSide(color: Colors.grey.shade600),
            top: BorderSide(color: Colors.transparent),
            right: BorderSide(color: Colors.transparent),
          ),
        ),
        lineBarsData: [
          LineChartBarData(
            spots: spots,
            isCurved: true,
            barWidth: 4,
            color: Colors.orange,
            dotData: FlDotData(
              show: true,
              //dotSize: 6,
              getDotPainter: (spot, percent, barData, index) =>
                  FlDotCirclePainter(radius: 4.5, color: Colors.deepOrange),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPriceTrendDetails(MarketItem item) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.orange.shade50.withOpacity(0.3),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: List.generate(item.historicalPrices.length, (index) {
          final price = item.historicalPrices[index];
          final trend = index == 0
              ? '–'
              : price > item.historicalPrices[index - 1]
              ? '↑'
              : price < item.historicalPrices[index - 1]
              ? '↓'
              : '→';
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 2),
            child: Row(
              children: [
                Text('Period ${index + 1}: ',
                    style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        color: Colors.black87)),
                Text('${price.toStringAsFixed(0)} ${item.unit}  ',
                    style: const TextStyle(fontSize: 14, color: Colors.black87)),
                Text(trend,
                    style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: trend == '↑'
                            ? Colors.green
                            : trend == '↓'
                            ? Colors.red
                            : Colors.grey)),
              ],
            ),
          );
        }),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: const Text("🌾 Market & Prices"),
          backgroundColor: Colors.green.shade800),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            _buildCategorySelector(),
            const SizedBox(height: 8),
            _buildStateFilter(),
            const SizedBox(height: 12),
            Expanded(
              child: _isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : _filteredItems.isEmpty
                  ? const Center(child: Text("No data found.", style: TextStyle(fontSize: 16)))
                  : RefreshIndicator(
                onRefresh: _loadItems,
                child: ListView.builder(
                  itemCount: _filteredItems.length,
                  itemBuilder: (_, index) =>
                      _buildMarketCard(_filteredItems[index]),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
