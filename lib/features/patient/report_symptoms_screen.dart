import 'dart:ui';
import 'package:flutter/material.dart';

class ReportSymptomsScreen extends StatefulWidget {
  const ReportSymptomsScreen({super.key});

  @override
  State<ReportSymptomsScreen> createState() => _ReportSymptomsScreenState();
}

class _ReportSymptomsScreenState extends State<ReportSymptomsScreen> {
  final List<String> _selectedSymptoms = ['Fever'];
  String _duration = 'Just Today';
  double _severity = 5;

  final List<Map<String, dynamic>> _symptoms = [
    {'name': 'Fever', 'icon': Icons.thermostat},
    {'name': 'Cough', 'icon': Icons.air},
    {'name': 'Headache', 'icon': Icons.mood_bad},
    {'name': 'Chest Pain', 'icon': Icons.favorite},
    {'name': 'Weakness', 'icon': Icons.battery_alert},
    {'name': 'Vomiting', 'icon': Icons.sick},
    {'name': 'Diarrhea', 'icon': Icons.water_drop},
    {'name': 'Breathing', 'icon': Icons.masks},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7F8),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF4F7F8),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF1F3B4D)),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          'Report Your Symptoms',
          style: TextStyle(
            color: Color(0xFF1F3B4D),
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.only(left: 20, right: 20, bottom: 100),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildProgressIndicator(),
                const SizedBox(height: 24),
                _buildSectionTitle('1', 'What are you feeling?'),
                const SizedBox(height: 16),
                _buildSymptomsGrid(),
                const SizedBox(height: 32),
                _buildSectionTitle('2', 'How long for?'),
                const SizedBox(height: 16),
                _buildDurationList(),
                const SizedBox(height: 32),
                _buildSectionTitle('3', 'Pain Severity'),
                const SizedBox(height: 8),
                const Text(
                  '1 is mild, 10 is unbearable',
                  style: TextStyle(color: Color(0xFF788E9B), fontSize: 12),
                ),
                const SizedBox(height: 16),
                _buildSeveritySlider(),
                const SizedBox(height: 32),
                _buildSectionTitle('4', 'Describe it (Voice)'),
                const SizedBox(height: 16),
                _buildVoiceCard(),
                const SizedBox(height: 32),
                _buildSectionTitle('5', 'Add a Photo'),
                const SizedBox(height: 16),
                _buildPhotoCard(),
                const SizedBox(height: 32),
                ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.analytics_outlined),
                  label: const Text(
                    'Analyze Symptoms',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1AA6A6),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 0,
                  ),
                ),
                const SizedBox(height: 48), // Space for bottom nav and SOS
              ],
            ),
          ),
          Positioned(
            right: 20,
            bottom: 20,
            child: FloatingActionButton(
              onPressed: () {},
              backgroundColor: const Color(0xFFE53935),
              child: const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.emergency, color: Colors.white, size: 24),
                  Text(
                    'SOS',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF1AA6A6),
        unselectedItemColor: const Color(0xFF788E9B),
        currentIndex: 0,
        backgroundColor: Colors.white,
        elevation: 10,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.history_outlined),
            label: 'History',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_box_outlined),
            label: 'Clinic',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  Widget _buildProgressIndicator() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            Text(
              'Assessment Progress',
              style: TextStyle(
                color: Color(0xFF1AA6A6),
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
            Text(
              'Step 1 of 5',
              style: TextStyle(color: Color(0xFF788E9B), fontSize: 12),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: 0.2, // Step 1 of 5
            backgroundColor: const Color(0xFF1AA6A6).withOpacity(0.2),
            valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF1AA6A6)),
            minHeight: 8,
          ),
        ),
      ],
    );
  }

  Widget _buildSectionTitle(String number, String title) {
    return Row(
      children: [
        Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            color: const Color(0xFFE4F4F5),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(
              number,
              style: const TextStyle(
                color: Color(0xFF1AA6A6),
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1F3B4D),
          ),
        ),
      ],
    );
  }

  Widget _buildSymptomsGrid() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 1.5,
      ),
      itemCount: _symptoms.length,
      itemBuilder: (context, index) {
        final symptom = _symptoms[index];
        final isSelected = _selectedSymptoms.contains(symptom['name']);

        return GestureDetector(
          onTap: () {
            setState(() {
              if (isSelected) {
                _selectedSymptoms.remove(symptom['name']);
              } else {
                _selectedSymptoms.add(symptom['name']);
              }
            });
          },
          child: Container(
            decoration: BoxDecoration(
              color: isSelected ? const Color(0xFFE4F4F5) : Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isSelected
                    ? const Color(0xFF1AA6A6)
                    : Colors.transparent,
                width: 1.5,
              ),
              boxShadow: isSelected
                  ? []
                  : [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.02),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  symptom['icon'],
                  size: 32,
                  color: isSelected
                      ? const Color(0xFF1AA6A6)
                      : const Color(0xFF1F3B4D),
                ),
                const SizedBox(height: 8),
                Text(
                  symptom['name'],
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: isSelected
                        ? const Color(0xFF1AA6A6)
                        : const Color(0xFF1F3B4D),
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildDurationList() {
    return Column(
      children: ['Just Today', '2 - 3 Days', '1 Week or more'].map((duration) {
        final isSelected = _duration == duration;
        return Padding(
          padding: const EdgeInsets.only(bottom: 12.0),
          child: GestureDetector(
            onTap: () => setState(() => _duration = duration),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: isSelected
                      ? const Color(0xFF1AA6A6)
                      : const Color(0xFFE0E8EC),
                  width: isSelected ? 1.5 : 1,
                ),
              ),
              child: Text(
                duration,
                style: TextStyle(
                  fontSize: 16,
                  color: isSelected
                      ? const Color(0xFF1AA6A6)
                      : const Color(0xFF1F3B4D),
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildSeveritySlider() {
    return Column(
      children: [
        SliderTheme(
          data: SliderThemeData(
            activeTrackColor: const Color(0xFF1AA6A6),
            inactiveTrackColor: const Color(0xFF1AA6A6).withOpacity(0.2),
            thumbColor: const Color(0xFF1AA6A6),
            trackHeight: 8,
            overlayColor: const Color(0xFF1AA6A6).withOpacity(0.2),
          ),
          child: Slider(
            value: _severity,
            min: 1,
            max: 10,
            divisions: 9,
            onChanged: (value) {
              setState(() {
                _severity = value;
              });
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(10, (index) {
              int val = index + 1;
              bool isSelected = val == _severity.round();
              return Text(
                val.toString(),
                style: TextStyle(
                  color: isSelected
                      ? const Color(0xFF1AA6A6)
                      : const Color(0xFF788E9B),
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  fontSize: isSelected ? 16 : 12,
                ),
              );
            }),
          ),
        ),
      ],
    );
  }

  Widget _buildVoiceCard() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 32),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFF1AA6A6),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF1AA6A6).withOpacity(0.3),
                  blurRadius: 16,
                  spreadRadius: 4,
                ),
              ],
            ),
            child: const Icon(Icons.mic, color: Colors.white, size: 32),
          ),
          const SizedBox(height: 24),
          const Text(
            'Tap to start speaking',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1F3B4D),
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Easier for those who prefer not to type',
            style: TextStyle(fontSize: 12, color: Color(0xFF788E9B)),
          ),
        ],
      ),
    );
  }

  Widget _buildPhotoCard() {
    return CustomPaint(
      painter: _DashedBorderPainter(),
      child: InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(20),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 40),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Icon(
                Icons.camera_alt_outlined,
                color: Color(0xFF1AA6A6),
                size: 40,
              ),
              SizedBox(height: 12),
              Text(
                'Take a Picture',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1AA6A6),
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DashedBorderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF1AA6A6).withOpacity(0.4)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    const dashWidth = 8.0;
    const dashSpace = 6.0;

    final RRect rrect = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, 0, size.width, size.height),
      const Radius.circular(20),
    );

    Path path = Path()..addRRect(rrect);
    PathMetrics pathMetrics = path.computeMetrics();

    Path dashedPath = Path();
    for (PathMetric pathMetric in pathMetrics) {
      double distance = 0.0;
      while (distance < pathMetric.length) {
        dashedPath.addPath(
          pathMetric.extractPath(distance, distance + dashWidth),
          Offset.zero,
        );
        distance += dashWidth + dashSpace;
      }
    }
    canvas.drawPath(dashedPath, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
