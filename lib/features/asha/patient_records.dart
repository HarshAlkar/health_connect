import 'package:flutter/material.dart';
import '../../widgets/severity_badge.dart';

/// Patient Records Screen
/// ASHA can view all assigned patient records with filters
class PatientRecordsScreen extends StatefulWidget {
  final bool filterHighRisk;

  const PatientRecordsScreen({
    super.key,
    this.filterHighRisk = false,
  });

  @override
  State<PatientRecordsScreen> createState() => _PatientRecordsScreenState();
}

class _PatientRecordsScreenState extends State<PatientRecordsScreen> {
  String? _selectedVillage;
  String? _selectedSeverity;
  final TextEditingController _searchController = TextEditingController();

  // Mock patient data
  final List<Map<String, dynamic>> _patients = [
    {
      'name': 'Ramesh Kumar',
      'age': 45,
      'village': 'Village A',
      'severity': SeverityLevel.red,
      'lastVisit': '2026-01-25',
    },
    {
      'name': 'Priya Sharma',
      'age': 32,
      'village': 'Village B',
      'severity': SeverityLevel.yellow,
      'lastVisit': '2026-01-26',
    },
    {
      'name': 'Amit Singh',
      'age': 28,
      'village': 'Village A',
      'severity': SeverityLevel.green,
      'lastVisit': '2026-01-27',
    },
    {
      'name': 'Sunita Devi',
      'age': 55,
      'village': 'Village C',
      'severity': SeverityLevel.red,
      'lastVisit': '2026-01-24',
    },
  ];

  List<Map<String, dynamic>> get _filteredPatients {
    var filtered = List<Map<String, dynamic>>.from(_patients);

    if (widget.filterHighRisk) {
      filtered = filtered
          .where((p) =>
              p['severity'] == SeverityLevel.red ||
              p['severity'] == SeverityLevel.yellow)
          .toList();
    }

    if (_selectedVillage != null) {
      filtered = filtered
          .where((p) => p['village'] == _selectedVillage)
          .toList();
    }

    if (_selectedSeverity != null) {
      SeverityLevel? severity;
      switch (_selectedSeverity) {
        case 'Emergency':
          severity = SeverityLevel.red;
          break;
        case 'Monitor':
          severity = SeverityLevel.yellow;
          break;
        case 'Normal':
          severity = SeverityLevel.green;
          break;
      }
      if (severity != null) {
        filtered =
            filtered.where((p) => p['severity'] == severity).toList();
      }
    }

    final searchQuery = _searchController.text.toLowerCase();
    if (searchQuery.isNotEmpty) {
      filtered = filtered
          .where((p) =>
              p['name'].toString().toLowerCase().contains(searchQuery))
          .toList();
    }

    return filtered;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _viewPatientDetails(Map<String, dynamic> patient) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(patient['name']),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Age: ${patient['age']}'),
            Text('Village: ${patient['village']}'),
            Text('Last Visit: ${patient['lastVisit']}'),
            const SizedBox(height: 8),
            SeverityBadge(
              severity: patient['severity'],
              label: '',
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              // Navigate to detailed patient view (to be implemented)
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Detailed patient view will be implemented'),
                ),
              );
            },
            child: const Text('View Details'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.filterHighRisk
            ? 'High-Risk Patients'
            : 'Patient Records'),
      ),
      body: Column(
        children: [
          // Search and filters
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                // Search bar
                TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: 'Search by name...',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: _searchController.text.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              setState(() {
                                _searchController.clear();
                              });
                            },
                          )
                        : null,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onChanged: (_) => setState(() {}),
                ),

                const SizedBox(height: 12),

                // Filter chips
                Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        value: _selectedVillage,
                        decoration: const InputDecoration(
                          labelText: 'Village',
                          contentPadding:
                              EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          border: OutlineInputBorder(),
                        ),
                        items: const [
                          DropdownMenuItem(value: 'Village A', child: Text('Village A')),
                          DropdownMenuItem(value: 'Village B', child: Text('Village B')),
                          DropdownMenuItem(value: 'Village C', child: Text('Village C')),
                        ],
                        onChanged: (value) {
                          setState(() {
                            _selectedVillage = value;
                          });
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        value: _selectedSeverity,
                        decoration: const InputDecoration(
                          labelText: 'Severity',
                          contentPadding:
                              EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          border: OutlineInputBorder(),
                        ),
                        items: const [
                          DropdownMenuItem(value: 'Emergency', child: Text('Emergency')),
                          DropdownMenuItem(value: 'Monitor', child: Text('Monitor')),
                          DropdownMenuItem(value: 'Normal', child: Text('Normal')),
                        ],
                        onChanged: (value) {
                          setState(() {
                            _selectedSeverity = value;
                          });
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Patient list
          Expanded(
            child: _filteredPatients.isEmpty
                ? const Center(
                    child: Text('No patients found'),
                  )
                : ListView.builder(
                    itemCount: _filteredPatients.length,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemBuilder: (context, index) {
                      final patient = _filteredPatients[index];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: Theme.of(context)
                                .colorScheme
                                .primary
                                .withOpacity(0.1),
                            child: Icon(
                              Icons.person,
                              color: Theme.of(context).colorScheme.primary,
                            ),
                          ),
                          title: Text(patient['name']),
                          subtitle: Text(
                              '${patient['age']} years • ${patient['village']}'),
                          trailing: SeverityBadge(
                            severity: patient['severity'],
                            label: '',
                          ),
                          onTap: () => _viewPatientDetails(patient),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
