import 'package:flutter/material.dart';
import 'package:intl/intl.dart'; // For date formatting, add intl: ^0.17.0 (or newer) to pubspec.yaml
import 'package:url_launcher/url_launcher.dart';

// --- Data Models and Service (Ideally in separate files for a larger app) ---
// (SchemeCategory, Scheme, SchemeService classes from the previous response go here)
// ... (Paste the SchemeCategory, Scheme, and SchemeService classes here) ...
enum SchemeCategory { cropInsurance, subsidy, equipment, training, loan, general }

extension SchemeCategoryExtension on SchemeCategory {
  String get displayName {
    switch (this) {
      case SchemeCategory.cropInsurance:
        return 'Crop Insurance';
      case SchemeCategory.subsidy:
        return 'Subsidies';
      case SchemeCategory.equipment:
        return 'Equipment';
      case SchemeCategory.training:
        return 'Training';
      case SchemeCategory.loan:
        return 'Loans';
      case SchemeCategory.general:
        return 'General';
    }
  }

  IconData get icon {
    switch (this) {
      case SchemeCategory.cropInsurance:
        return Icons.shield_outlined;
      case SchemeCategory.subsidy:
        return Icons.account_balance_wallet_outlined;
      case SchemeCategory.equipment:
        return Icons.agriculture_outlined; // Changed for better relevance
      case SchemeCategory.training:
        return Icons.school_outlined;
      case SchemeCategory.loan:
        return Icons.monetization_on_outlined;
      case SchemeCategory.general:
        return Icons.campaign_outlined; // Changed for "announcements"
    }
  }
}

class Scheme {
  final String id;
  final String title;
  final String shortDescription;
  final String detailedDescription;
  final String officialUrl;
  final SchemeCategory category;
  final DateTime? applicationDeadline;
  final bool isNew;
  final List<String> eligibilityCriteria;
  final String benefitsSummary; // Renamed for clarity

  Scheme({
    required this.id,
    required this.title,
    required this.shortDescription,
    required this.detailedDescription,
    required this.officialUrl,
    required this.category,
    this.applicationDeadline,
    this.isNew = false,
    this.eligibilityCriteria = const [],
    this.benefitsSummary = "",
  });
}

class SchemeService {
  final List<Scheme> _allSchemes = [
    Scheme(
        id: "pm_kisan",
        title: "PM Kisan Samman Nidhi",
        shortDescription: "Direct income support for farmers.",
        detailedDescription:
        "The Pradhan Mantri Kisan Samman Nidhi (PM-KISAN) is a central sector scheme with 100% funding from Government of India. It has become operational from 1.12.2018. Under the scheme an income support of 6,000/- per year in three equal installments will be provided to all land holding farmer families.",
        officialUrl: "https://pmkisan.gov.in/",
        category: SchemeCategory.subsidy,
        isNew: true,
        eligibilityCriteria: [
          "Must be a landholding farmer family.",
          "Certain exclusions apply based on income and profession."
        ],
        benefitsSummary: "₹6000 per year in three installments."),
    Scheme(
        id: "soil_health",
        title: "Soil Health Card Scheme",
        shortDescription: "Promotes soil testing and balanced fertilization.",
        detailedDescription:
        "Soil Health Card Scheme is a scheme launched by the Government of India to assist State Governments to issue Soil Health Cards to all farmers in the country. The Soil Health Cards provide information to farmers on nutrient status of their soil along with recommendation on appropriate dosage of nutrients to be applied for improving soil health and its fertility.",
        officialUrl: "https://soilhealth.dac.gov.in/",
        category: SchemeCategory.training,
        applicationDeadline: DateTime(2024, 12, 31),
        eligibilityCriteria: ["All farmers are eligible."],
        benefitsSummary:
        "Information on soil nutrient status and fertilizer recommendations."),
    Scheme(
        id: "pmfby",
        title: "Pradhan Mantri Fasal Bima Yojana (PMFBY)",
        shortDescription: "Crop insurance against yield losses.",
        detailedDescription:
        "PMFBY aims at supporting sustainable production in agriculture sector by way of providing financial support to farmers suffering crop loss/damage arising out of unforeseen events, stabilizing the income of farmers to ensure their continuance in farming, encouraging farmers to adopt innovative and modern agricultural practices and ensuring flow of credit to the agriculture sector.",
        officialUrl: "https://pmfby.gov.in/",
        category: SchemeCategory.cropInsurance,
        eligibilityCriteria: [
          "All farmers including sharecroppers and tenant farmers growing notified crops in notified areas are eligible."
        ],
        benefitsSummary:
        "Insurance coverage and financial support in case of crop loss."),
    Scheme(
        id: "subsidy_equipment",
        title: "Agricultural Equipment Subsidy",
        shortDescription: "Subsidies for purchasing modern farming equipment.",
        detailedDescription: "Various state and central schemes offer subsidies on tractors, tillers, harvesters, and other agricultural machinery to promote mechanization and improve efficiency in farming.",
        officialUrl: "https://farmech.gov.in/", // Example URL
        category: SchemeCategory.equipment,
        isNew: true,
        eligibilityCriteria: ["Varies by state and specific equipment.", "Often targets small and marginal farmers."],
        benefitsSummary: "Reduced cost for acquiring essential farming equipment."
    ),
  ];

  Future<List<Scheme>> getSchemes({SchemeCategory? filterByCategory}) async {
    await Future.delayed(const Duration(milliseconds: 300)); // Simulate network delay
    if (filterByCategory != null) {
      return _allSchemes.where((s) => s.category == filterByCategory).toList();
    }
    return _allSchemes;
  }

  final Set<String> _userSubscriptions = {"pm_kisan"};

  Future<Set<String>> getUserSubscribedSchemeIds() async {
    await Future.delayed(const Duration(milliseconds: 50));
    return _userSubscriptions;
  }

  Future<void> toggleSubscription(String schemeId) async {
    await Future.delayed(const Duration(milliseconds: 100));
    if (_userSubscriptions.contains(schemeId)) {
      _userSubscriptions.remove(schemeId);
      debugPrint("Unsubscribed from $schemeId");
    } else {
      _userSubscriptions.add(schemeId);
      debugPrint("Subscribed to $schemeId");
    }
  }
}


// --- Schemes Page Widget ---

class SchemesPage extends StatefulWidget {
  const SchemesPage({super.key});

  @override
  State<SchemesPage> createState() => _SchemesPageState();
}

class _SchemesPageState extends State<SchemesPage> {
  final SchemeService _schemeService = SchemeService();
  List<Scheme>? _schemes;
  Set<String> _subscribedSchemeIds = {};
  SchemeCategory? _selectedCategoryFilter;
  bool _isLoading = true;
  int _unreadNotifications = 2;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    setState(() => _isLoading = true);
    final schemes = await _schemeService.getSchemes(filterByCategory: _selectedCategoryFilter);
    final subscriptions = await _schemeService.getUserSubscribedSchemeIds();
    setState(() {
      _schemes = schemes;
      _subscribedSchemeIds = subscriptions;
      _isLoading = false;
    });
  }

  Future<void> _toggleSubscription(String schemeId) async {
    await _schemeService.toggleSubscription(schemeId);
    _loadData();
  }

  Future<void> _openLink(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Could not open the link.")),
      );
    }
  }

  Widget _buildCategoryChips() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: SchemeCategory.values.map((category) {
          final isSelected = _selectedCategoryFilter == category;
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: ChoiceChip(
              label: Text(category.displayName),
              selected: isSelected,
              onSelected: (_) {
                setState(() {
                  _selectedCategoryFilter = isSelected ? null : category;
                });
                _loadData();
              },
              selectedColor: Colors.green.shade700,
              backgroundColor: Colors.green.shade100,
              labelStyle: TextStyle(color: isSelected ? Colors.white : Colors.black87),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildSchemeCard(Scheme scheme) {
    final isSubscribed = _subscribedSchemeIds.contains(scheme.id);
    // Inside _buildSchemeCard(Scheme scheme)

    return Card(
      color: Colors.white, // Changed from light green to white for contrast
      elevation: 6,
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(scheme.category.icon, color: Colors.green.shade800),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    scheme.title,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87, // Dark text
                    ),
                  ),
                ),
                if (scheme.isNew)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.orange.shade700,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Text(
                      "NEW",
                      style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              scheme.shortDescription,
              style: const TextStyle(color: Colors.black87),
            ),
            if (scheme.applicationDeadline != null)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  "Apply by: ${DateFormat.yMMMMd().format(scheme.applicationDeadline!)}",
                  style: const TextStyle(fontSize: 12, fontStyle: FontStyle.italic, color: Colors.black54),
                ),
              ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 6,
              runSpacing: 4,
              children: scheme.eligibilityCriteria
                  .map((c) => Chip(
                label: Text(c, style: const TextStyle(fontSize: 12, color: Colors.black87)),
                backgroundColor: Colors.green.shade100,
              ))
                  .toList(),
            ),
            const SizedBox(height: 8),
            Text(
              "Benefits: ${scheme.benefitsSummary}",
              style: const TextStyle(color: Colors.black87),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                // Subscribe button with gradient
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: isSubscribed
                          ? [Colors.green.shade700, Colors.green.shade900]
                          : [Colors.blue.shade400, Colors.blue.shade700],
                    ),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: ElevatedButton.icon(
                    onPressed: () => _toggleSubscription(scheme.id),
                    icon: Icon(isSubscribed ? Icons.check : Icons.add, color: Colors.white),
                    label: Text(isSubscribed ? "Subscribed" : "Subscribe", style: const TextStyle(color: Colors.white)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                OutlinedButton(
                  onPressed: () => _openLink(scheme.officialUrl),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.blue.shade800,
                    side: BorderSide(color: Colors.blue.shade400),
                  ),
                  child: const Text("Official Link"),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("🌱 Government Schemes"),
        backgroundColor: Colors.green.shade800,
        actions: [
          Stack(
            alignment: Alignment.topRight,
            children: [
              IconButton(
                icon: const Icon(Icons.notifications),
                onPressed: () {},
              ),
              if (_unreadNotifications > 0)
                Positioned(
                  right: 8,
                  top: 8,
                  child: CircleAvatar(
                    radius: 8,
                    backgroundColor: Colors.redAccent,
                    child: Text(
                      '$_unreadNotifications',
                      style: const TextStyle(fontSize: 10, color: Colors.white),
                    ),
                  ),
                ),
            ],
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            _buildCategoryChips(),
            const SizedBox(height: 12),
            Expanded(
              child: _isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : _schemes == null || _schemes!.isEmpty
                  ? const Center(child: Text("No schemes found."))
                  : RefreshIndicator(
                onRefresh: _loadData,
                child: ListView.builder(
                  itemCount: _schemes!.length,
                  itemBuilder: (_, index) => _buildSchemeCard(_schemes![index]),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
