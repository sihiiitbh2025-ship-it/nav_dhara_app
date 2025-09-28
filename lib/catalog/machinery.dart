import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

enum MachineCategory { tractors, harvesters, irrigation, drones, sensors, general }

extension MachineCategoryExtension on MachineCategory {
  String get displayName {
    switch (this) {
      case MachineCategory.tractors: return 'Tractors';
      case MachineCategory.harvesters: return 'Harvesters';
      case MachineCategory.irrigation: return 'Irrigation';
      case MachineCategory.drones: return 'Drones';
      case MachineCategory.sensors: return 'Sensors';
      case MachineCategory.general: return 'General';
    }
  }

  IconData get icon {
    switch (this) {
      case MachineCategory.tractors: return Icons.agriculture;
      case MachineCategory.harvesters: return Icons.grain;
      case MachineCategory.irrigation: return Icons.water_drop;
      case MachineCategory.drones: return Icons.air;
      case MachineCategory.sensors: return Icons.speed;
      case MachineCategory.general: return Icons.build;
    }
  }
}

class Machine {
  final String id;
  final String name;
  final String shortDescription;
  final String detailedDescription;
  final String officialUrl;
  final MachineCategory category;
  final bool isNew;

  Machine({
    required this.id,
    required this.name,
    required this.shortDescription,
    required this.detailedDescription,
    required this.officialUrl,
    required this.category,
    this.isNew = false,
  });
}

class MachineService {
  final List<Machine> _allMachines = [
    Machine(
      id: 'tractor_x',
      name: 'Tractor X2000',
      shortDescription: 'High efficiency tractor for small & medium farms.',
      detailedDescription: 'Tractor X2000 offers fuel efficiency, precision controls, and multiple attachments for modern agriculture.',
      officialUrl: 'https://example.com/tractor-x2000',
      category: MachineCategory.tractors,
      isNew: true,
    ),
    Machine(
      id: 'harvester_mega',
      name: 'Mega Harvester 500',
      shortDescription: 'Automated harvester for grain crops.',
      detailedDescription: 'Mega Harvester 500 reduces manual labor, increases yield collection, and integrates GPS mapping for optimized harvesting.',
      officialUrl: 'https://example.com/harvester-500',
      category: MachineCategory.harvesters,
    ),
    Machine(
      id: 'irrigation_drip',
      name: 'Drip Irrigation Kit',
      shortDescription: 'Water-saving irrigation system.',
      detailedDescription: 'Drip Irrigation Kit allows efficient water delivery to each plant root zone, reducing water waste and improving crop yield.',
      officialUrl: 'https://example.com/drip-irrigation',
      category: MachineCategory.irrigation,
      isNew: true,
    ),
    Machine(
      id: 'agri_drone',
      name: 'Agri Drone 4.0',
      shortDescription: 'Drone for field monitoring and crop spraying.',
      detailedDescription: 'Agri Drone 4.0 helps monitor crop health, spray fertilizers/pesticides evenly, and collect field data for smart farming.',
      officialUrl: 'https://example.com/agri-drone',
      category: MachineCategory.drones,
    ),
  ];

  Future<List<Machine>> getMachines({MachineCategory? filterByCategory}) async {
    await Future.delayed(const Duration(milliseconds: 300));
    if (filterByCategory != null) {
      return _allMachines.where((m) => m.category == filterByCategory).toList();
    }
    return _allMachines;
  }
}

class MachinesPage extends StatefulWidget {
  const MachinesPage({super.key});

  @override
  State<MachinesPage> createState() => _MachinesPageState();
}

class _MachinesPageState extends State<MachinesPage> {
  final MachineService _machineService = MachineService();
  List<Machine>? _machines;
  MachineCategory? _selectedCategoryFilter;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadMachines();
  }

  Future<void> _loadMachines() async {
    setState(() => _isLoading = true);
    final machines = await _machineService.getMachines(filterByCategory: _selectedCategoryFilter);
    setState(() {
      _machines = machines;
      _isLoading = false;
    });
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
        children: MachineCategory.values.map((category) {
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
                _loadMachines();
              },
              selectedColor: Colors.deepOrange.shade400,
              backgroundColor: Colors.orange.shade100,
              labelStyle: TextStyle(color: isSelected ? Colors.white : Colors.black87),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildMachineCard(Machine machine) {
    return Card(
      color: Colors.white,
      elevation: 5,
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(machine.category.icon, color: Colors.deepOrange.shade600),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    machine.name,
                    style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: Colors.black87),
                  ),
                ),
                if (machine.isNew)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.green.shade600,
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
            Text(machine.shortDescription, style: const TextStyle(color: Colors.black87)),
            const SizedBox(height: 8),
            Text(machine.detailedDescription, style: const TextStyle(color: Colors.black87)),
            const SizedBox(height: 12),
            Align(
              alignment: Alignment.bottomRight,
              child: OutlinedButton(
                onPressed: () => _openLink(machine.officialUrl),
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.blue.shade800,
                  side: BorderSide(color: Colors.blue.shade400),
                ),
                child: const Text("Learn More"),
              ),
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
        title: const Text("🚜 Machines & Tools"),
        backgroundColor: Colors.deepOrange.shade700,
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
                  : _machines == null || _machines!.isEmpty
                  ? const Center(child: Text("No machines found."))
                  : RefreshIndicator(
                onRefresh: _loadMachines,
                child: ListView.builder(
                  itemCount: _machines!.length,
                  itemBuilder: (_, index) => _buildMachineCard(_machines![index]),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
