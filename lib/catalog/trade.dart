import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:fl_chart/fl_chart.dart';

class TradePage extends StatefulWidget {
  const TradePage({super.key});

  @override
  State<TradePage> createState() => _TradePageState();
}

class _TradePageState extends State<TradePage> {
  final List<Map<String, dynamic>> _tradeProducts = [];
  final List<Map<String, dynamic>> _loanRequests = [];
  final List<Map<String, dynamic>> _tradeRecords = [];
  final List<Map<String, dynamic>> _walletTransactions = [];

  double _walletBalance = 1000;

  final _productNameController = TextEditingController();
  final _productPriceController = TextEditingController();
  final _loanAmountController = TextEditingController();
  final _bankNameController = TextEditingController();
  final _searchController = TextEditingController();

  File? _pickedImage;
  String _tradeType = "For Sale";
  String _selectedCategory = "Seeds";

  final List<String> _categories = ["Seeds", "Fertilizers", "Crops", "Tools"];

  Future<void> _pickImage() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() => _pickedImage = File(picked.path));
    }
  }

  void _addProduct() {
    if (_productNameController.text.isNotEmpty &&
        _productPriceController.text.isNotEmpty) {
      setState(() {
        _tradeProducts.add({
          "name": _productNameController.text,
          "price": _productPriceController.text,
          "type": _tradeType,
          "category": _selectedCategory,
          "image": _pickedImage,
          "verified": true,
        });
        _walletTransactions.add({
          "title": "Trade Listed",
          "amount": "+50",
          "date": DateTime.now().toString()
        });
        _walletBalance += 50;

        _productNameController.clear();
        _productPriceController.clear();
        _pickedImage = null;
      });
    }
  }

  void _applyForLoan() {
    if (_loanAmountController.text.isNotEmpty &&
        _bankNameController.text.isNotEmpty) {
      setState(() {
        _loanRequests.add({
          "bank": _bankNameController.text,
          "amount": _loanAmountController.text,
          "status": "Pending",
        });
      });
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text("✅ Loan application submitted successfully!")));
      _loanAmountController.clear();
      _bankNameController.clear();
    }
  }

  Widget _buildSectionHeader(String title, IconData icon, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(icon, color: color),
          const SizedBox(width: 8),
          Text(title,
              style: TextStyle(
                  fontSize: 20, fontWeight: FontWeight.bold, color: color)),
        ],
      ),
    );
  }

  Widget _buildProductCard(Map<String, dynamic> p) {
    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: p["image"] != null
            ? ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.file(p["image"],
              width: 50, height: 50, fit: BoxFit.cover),
        )
            : const Icon(Icons.shopping_bag,
            size: 40, color: Colors.green),
        title: Row(
          children: [
            Text(p["name"],
                style: const TextStyle(
                    fontWeight: FontWeight.bold, fontSize: 16)),
            if (p["verified"])
              const Padding(
                padding: EdgeInsets.only(left: 6),
                child: Icon(Icons.verified, color: Colors.blue, size: 18),
              )
          ],
        ),
        subtitle: Text("₹${p["price"]} • ${p["category"]}",
            style: const TextStyle(color: Colors.black87)),
        trailing: Text(p["type"],
            style: TextStyle(
                fontWeight: FontWeight.bold,
                color: p["type"] == "For Sale"
                    ? Colors.green.shade700
                    : Colors.blue.shade700)),
        onTap: () {
          showDialog(
              context: context,
              builder: (_) => AlertDialog(
                title: Text("Chat with ${p["name"]} seller"),
                content: const Text("💬 Chat feature coming soon..."),
              ));
        },
      ),
    );
  }

  Widget _buildWalletCard() {
    return Card(
      color: Colors.green.shade50,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("💰 Wallet Balance",
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.green.shade900)),
            Text("₹$_walletBalance",
                style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.black)),
            const SizedBox(height: 10),
            ..._walletTransactions
                .map((tx) => ListTile(
              dense: true,
              title: Text(tx["title"],
                  style: const TextStyle(color: Colors.black87)),
              subtitle: Text(tx["date"],
                  style: const TextStyle(fontSize: 12)),
              trailing: Text(tx["amount"],
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: tx["amount"].toString().contains("+")
                          ? Colors.green
                          : Colors.red)),
            ))
                .toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildAnalyticsChart() {
    int totalTrades = _tradeRecords.length;
    int totalLoans = _loanRequests.length;

    return Card(
      elevation: 4,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "📊 Trade & Finance Analytics",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 250,
              child: BarChart(
                BarChartData(
                  alignment: BarChartAlignment.spaceAround,
                  barTouchData: BarTouchData(
                    enabled: true,
                    touchTooltipData: BarTouchTooltipData(
                      getTooltipItem: (group, groupIndex, rod, rodIndex) {
                        String label;
                        switch (group.x.toInt()) {
                          case 0:
                            label = "Wallet Balance";
                            break;
                          case 1:
                            label = "Total Trades";
                            break;
                          case 2:
                            label = "Loan Requests";
                            break;
                          default:
                            label = "";
                        }
                        return BarTooltipItem(
                          "$label\n${rod.toY.toInt()}",
                          const TextStyle(color: Colors.white),
                        );
                      },
                    ),
                  ),
                  titlesData: FlTitlesData(
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    rightTitles: AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    topTitles: AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (double value, TitleMeta meta) {
                          switch (value.toInt()) {
                            case 0:
                              return const Text("Balance");
                            case 1:
                              return const Text("Trades");
                            case 2:
                              return const Text("Loans");
                          }
                          return const Text("");
                        },
                      ),
                    ),
                  ),
                  borderData: FlBorderData(show: false),
                  gridData: FlGridData(show: false),
                  barGroups: [
                    BarChartGroupData(x: 0, barRods: [
                      BarChartRodData(
                        toY: _walletBalance,
                        color: Colors.green,
                        width: 25,
                        borderRadius: BorderRadius.circular(6),
                      )
                    ], showingTooltipIndicators: [0]),
                    BarChartGroupData(x: 1, barRods: [
                      BarChartRodData(
                        toY: totalTrades.toDouble(),
                        color: Colors.orange,
                        width: 25,
                        borderRadius: BorderRadius.circular(6),
                      )
                    ], showingTooltipIndicators: [0]),
                    BarChartGroupData(x: 2, barRods: [
                      BarChartRodData(
                        toY: totalLoans.toDouble(),
                        color: Colors.blue,
                        width: 25,
                        borderRadius: BorderRadius.circular(6),
                      )
                    ], showingTooltipIndicators: [0]),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }


  Widget _buildGovtSchemes() {
    return Card(
      color: Colors.yellow.shade50,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 4,
      child: ListTile(
        leading: const Icon(Icons.policy, color: Colors.orange, size: 30),
        title: const Text("🌟 Govt Subsidy Available",
            style: TextStyle(fontWeight: FontWeight.bold)),
        subtitle: const Text("Get 30% subsidy on organic fertilizers",
            style: TextStyle(color: Colors.black87)),
        trailing: ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                  content: Text("Applied for subsidy successfully!")));
            },
            child: const Text("Apply")),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final filteredProducts = _tradeProducts
        .where((p) => p["name"]
        .toLowerCase()
        .contains(_searchController.text.toLowerCase()))
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text("🌾 Farmer Trade & Finance"),
        backgroundColor: Colors.green.shade800,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionHeader("Search & Filter", Icons.search,
                Colors.green.shade700),
            TextField(
              controller: _searchController,
              decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.search),
                  hintText: "Search products..."),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 10),
            DropdownButton<String>(
              value: _selectedCategory,
              items: _categories
                  .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                  .toList(),
              onChanged: (v) => setState(() => _selectedCategory = v!),
            ),
            const SizedBox(height: 16),

            _buildSectionHeader("🛒 Add Trade Item", Icons.shopping_cart,
                Colors.green.shade700),
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    DropdownButtonFormField<String>(
                      value: _tradeType,
                      items: ["For Sale", "Want to Buy"]
                          .map((t) =>
                          DropdownMenuItem(value: t, child: Text(t)))
                          .toList(),
                      onChanged: (v) => setState(() => _tradeType = v!),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                        controller: _productNameController,
                        decoration: const InputDecoration(
                            border: OutlineInputBorder(),
                            labelText: "Product Name")),
                    const SizedBox(height: 8),
                    TextField(
                        controller: _productPriceController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                            border: OutlineInputBorder(),
                            labelText: "Price (₹)")),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        ElevatedButton(
                            style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.green),
                            onPressed: _pickImage,
                            child: const Text("Upload Image")),
                        if (_pickedImage != null)
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Image.file(_pickedImage!,
                                  width: 60,
                                  height: 60,
                                  fit: BoxFit.cover),
                            ),
                          )
                      ],
                    ),
                    const SizedBox(height: 8),
                    ElevatedButton(
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green),
                        onPressed: _addProduct,
                        child: const Text("Add Item"))
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),

            ...filteredProducts.map(_buildProductCard).toList(),
            const SizedBox(height: 12),
            _buildSectionHeader("💰 Wallet", Icons.account_balance_wallet,
                Colors.green.shade900),
            _buildWalletCard(),
            const SizedBox(height: 12),
            _buildSectionHeader("📊 Analytics", Icons.bar_chart,
                Colors.blue.shade700),
            _buildAnalyticsChart(),
            const SizedBox(height: 12),
            _buildSectionHeader(
                "🏦 Loans & Finance", Icons.account_balance, Colors.blue),
            Card(
              color: Colors.blue.shade50,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    TextField(
                        controller: _loanAmountController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                            border: OutlineInputBorder(),
                            labelText: "Loan Amount (₹)")),
                    const SizedBox(height: 8),
                    TextField(
                        controller: _bankNameController,
                        decoration: const InputDecoration(
                            border: OutlineInputBorder(),
                            labelText: "Bank Name")),
                    const SizedBox(height: 8),
                    ElevatedButton(
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue),
                        onPressed: _applyForLoan,
                        child: const Text("Apply Loan")),
                    const SizedBox(height: 12),
                    ..._loanRequests
                        .map((loan) => ListTile(
                      leading: const Icon(Icons.account_balance,
                          color: Colors.blue),
                      title: Text(
                          "₹${loan["amount"]} from ${loan["bank"]}",
                          style: const TextStyle(color: Colors.black)),
                      subtitle: Text("Status: ${loan["status"]}"),
                      trailing: const Icon(Icons.timeline,
                          color: Colors.orange),
                    ))
                        .toList(),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            _buildSectionHeader("🌟 Govt Schemes", Icons.policy,
                Colors.orange.shade700),
            _buildGovtSchemes(),
          ],
        ),
      ),
    );
  }
}
