import 'package:flutter/material.dart';
import '../../widgets/connectivity_status_widget.dart';
import '../../core/services/connectivity_service.dart';
import '../../core/services/local_storage_service.dart';

/// Patient Registration Screen
/// ASHA workers can register patients who cannot use smartphones
class PatientRegistrationScreen extends StatefulWidget {
  const PatientRegistrationScreen({super.key});

  @override
  State<PatientRegistrationScreen> createState() =>
      _PatientRegistrationScreenState();
}

class _PatientRegistrationScreenState
    extends State<PatientRegistrationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _ageController = TextEditingController();
  final _phoneController = TextEditingController();
  final _villageController = TextEditingController();
  final _familyIdController = TextEditingController();
  String? _selectedGender;

  @override
  void dispose() {
    _nameController.dispose();
    _ageController.dispose();
    _phoneController.dispose();
    _villageController.dispose();
    _familyIdController.dispose();
    super.dispose();
  }

  void _handleRegister() async {
    if (_formKey.currentState!.validate()) {
      final connectivityService = ConnectivityService();
      final storageService = LocalStorageService();

      // Prepare patient data
      final patientData = {
        'name': _nameController.text,
        'age': int.parse(_ageController.text),
        'gender': _selectedGender,
        'phone': _phoneController.text.isEmpty ? null : _phoneController.text,
        'village': _villageController.text,
        'familyId': _familyIdController.text.isEmpty
            ? null
            : _familyIdController.text,
        'registeredBy': 'ASHA Worker', // Mock ASHA ID
      };

      // Save registration offline (offline-first)
      await storageService.savePatientRegistration(
        patientData: patientData,
        timestamp: DateTime.now(),
      );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              connectivityService.isOnline
                  ? 'Patient registered and synced successfully'
                  : 'Patient registered offline. Will sync when online.',
            ),
            backgroundColor: connectivityService.isOnline
                ? Colors.green
                : Colors.orange,
          ),
        );
        Navigator.of(context).pop();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Register Patient'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Connectivity Status
                const ConnectivityStatusWidget(compact: false),
                const SizedBox(height: 16),

                // Info card
                Card(
                  color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                  child: const Padding(
                    padding: EdgeInsets.all(16.0),
                    child: Row(
                      children: [
                        Icon(Icons.info_outline, size: 20),
                        SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            'Registering a patient on their behalf. Patient account will be created under your supervision.',
                            style: TextStyle(fontSize: 14),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Offline notice
                ListenableBuilder(
                  listenable: ConnectivityService(),
                  builder: (context, _) {
                    final connectivityService = ConnectivityService();
                    if (!connectivityService.isOnline) {
                      return Card(
                        color: Colors.orange.withOpacity(0.1),
                        margin: const EdgeInsets.only(top: 16),
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Row(
                            children: [
                              Icon(Icons.cloud_off, size: 20, color: Colors.orange[700]),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  'Offline Mode - Registration will be saved locally and synced when online.',
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: Colors.orange[900],
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }
                    return const SizedBox.shrink();
                  },
                ),

                const SizedBox(height: 24),

                // Patient Name
                TextFormField(
                  controller: _nameController,
                  decoration: const InputDecoration(
                    labelText: 'Patient Name *',
                    hintText: 'Enter full name',
                    prefixIcon: Icon(Icons.person_outlined),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter patient name';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 20),

                // Age
                TextFormField(
                  controller: _ageController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Age *',
                    hintText: 'Enter age',
                    prefixIcon: Icon(Icons.calendar_today_outlined),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter age';
                    }
                    final age = int.tryParse(value);
                    if (age == null || age < 1 || age > 120) {
                      return 'Please enter a valid age';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 20),

                // Gender
                DropdownButtonFormField<String>(
                  value: _selectedGender,
                  decoration: const InputDecoration(
                    labelText: 'Gender *',
                    prefixIcon: Icon(Icons.person_outline),
                  ),
                  items: const [
                    DropdownMenuItem(value: 'Male', child: Text('Male')),
                    DropdownMenuItem(value: 'Female', child: Text('Female')),
                    DropdownMenuItem(value: 'Other', child: Text('Other')),
                  ],
                  onChanged: (value) {
                    setState(() {
                      _selectedGender = value;
                    });
                  },
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please select gender';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 20),

                // Phone (optional)
                TextFormField(
                  controller: _phoneController,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(
                    labelText: 'Phone Number (Optional)',
                    hintText: 'Enter phone number',
                    prefixIcon: Icon(Icons.phone_outlined),
                  ),
                ),

                const SizedBox(height: 20),

                // Village
                TextFormField(
                  controller: _villageController,
                  decoration: const InputDecoration(
                    labelText: 'Village *',
                    hintText: 'Enter village name',
                    prefixIcon: Icon(Icons.location_on_outlined),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter village name';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 20),

                // Family ID (optional)
                TextFormField(
                  controller: _familyIdController,
                  decoration: const InputDecoration(
                    labelText: 'Family ID (Optional)',
                    hintText: 'Enter family ID if applicable',
                    prefixIcon: Icon(Icons.family_restroom_outlined),
                  ),
                ),

                const SizedBox(height: 32),

                // Register button
                ElevatedButton(
                  onPressed: _handleRegister,
                  child: const Padding(
                    padding: EdgeInsets.symmetric(vertical: 16),
                    child: Text(
                      'Register Patient',
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
