import 'dart:ui';
import 'package:flutter/material.dart';
import 'report_symptoms_screen.dart';

class FamilyScreen extends StatelessWidget {
  const FamilyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7F8),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF4F7F8),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF1AA6A6)),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          'My Family',
          style: TextStyle(
            color: Color(0xFF1F3B4D),
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const OfflineBanner(),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Family Members',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1F3B4D),
                  ),
                ),
                TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(
                    Icons.person_add_alt_1_outlined,
                    size: 18,
                    color: Color(0xFF1AA6A6),
                  ),
                  label: const Text(
                    'Add New',
                    style: TextStyle(
                      color: Color(0xFF1AA6A6),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            const FamilyCard(
              name: 'Ramesh',
              relation: 'Self',
              age: 45,
              gender: 'Male',
              healthStatus: 'HEALTHY',
              statusColor: Colors.green,
              avatarUrl: 'https://i.pravatar.cc/150?img=11',
            ),
            const SizedBox(height: 16),
            const FamilyCard(
              name: 'Anjali',
              relation: 'Wife',
              age: 42,
              gender: 'Female',
              healthStatus: 'ELEVATED BP',
              statusColor: Colors.orange,
              avatarUrl: 'https://i.pravatar.cc/150?img=5',
            ),
            const SizedBox(height: 16),
            const FamilyCard(
              name: 'Suresh',
              relation: 'Son',
              age: 12,
              gender: 'Male',
              healthStatus: 'NORMAL',
              statusColor: Colors.green,
              avatarUrl: 'https://i.pravatar.cc/150?img=12',
            ),
            const SizedBox(height: 24),
            const AddFamilyCard(),
          ],
        ),
      ),
    );
  }
}

class OfflineBanner extends StatelessWidget {
  const OfflineBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFE4F4F5),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF1AA6A6).withOpacity(0.3)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.cloud_off, color: Color(0xFF1AA6A6), size: 28),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Offline Mode',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1F3B4D),
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Data may be delayed. Syncing when online.',
                  style: TextStyle(color: Color(0xFF788E9B), fontSize: 13),
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1AA6A6),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    minimumSize: const Size(80, 36),
                    elevation: 0,
                  ),
                  child: const Text('Retry'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class FamilyCard extends StatelessWidget {
  final String name;
  final String relation;
  final int age;
  final String gender;
  final String healthStatus;
  final Color statusColor;
  final String avatarUrl;

  const FamilyCard({
    super.key,
    required this.name,
    required this.relation,
    required this.age,
    required this.gender,
    required this.healthStatus,
    required this.statusColor,
    required this.avatarUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 30,
                backgroundColor: Colors.grey.shade200,
                backgroundImage: NetworkImage(avatarUrl),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          name,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1F3B4D),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          '($relation)',
                          style: const TextStyle(
                            fontSize: 14,
                            color: Color(0xFF788E9B),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Age: $age | $gender',
                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xFF788E9B),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  healthStatus,
                  style: TextStyle(
                    color: statusColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 10,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildActionButton(
                Icons.remove_red_eye_outlined,
                'View Health',
                null,
              ),
              _buildActionButton(Icons.add_circle_outline, 'Add Vitals', null),
              _buildActionButton(Icons.note_alt_outlined, 'Symptoms', () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => const ReportSymptomsScreen(),
                  ),
                );
              }),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(
    IconData icon,
    String label,
    VoidCallback? onPressed,
  ) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4.0),
        child: ElevatedButton.icon(
          onPressed: onPressed ?? () {},
          icon: Icon(icon, size: 16),
          label: Text(
            label,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFE4F4F5),
            foregroundColor: const Color(0xFF1AA6A6),
            padding: const EdgeInsets.symmetric(vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
            ),
            elevation: 0,
          ),
        ),
      ),
    );
  }
}

class AddFamilyCard extends StatelessWidget {
  const AddFamilyCard({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _DashedBorderPainter(),
      child: InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(20),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 24),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Icon(Icons.person_add_alt_1_outlined, color: Color(0xFF1AA6A6)),
              SizedBox(width: 12),
              Text(
                'Add Family Member',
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
