import 'dart:ui';
import 'package:flutter/material.dart';

class HealthVitalsScreen extends StatefulWidget {
  const HealthVitalsScreen({super.key});

  @override
  State<HealthVitalsScreen> createState() => _HealthVitalsScreenState();
}

class _HealthVitalsScreenState extends State<HealthVitalsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7F8),
      body: SafeArea(
        child: Column(
          children: [
            const TopOfflineBanner(),
            _buildAppBar(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _buildSectionHeader(
                      'Today\'s Summary',
                      'Updated 2 hours ago via HealthConnect Sync',
                    ),
                    const SizedBox(height: 16),
                    const VitalsGrid(),
                    const SizedBox(height: 24),
                    const HeartRateTrendCard(),
                    const SizedBox(height: 32),
                    const PrimaryButton(text: '+ Add New Reading'),
                    const SizedBox(height: 16),
                    const SecondaryButton(text: '⟳ Sync with Device'),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: () => Navigator.of(context).pop(),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: const BoxDecoration(
                color: Color(0xFFE4F4F5),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.arrow_back, color: Color(0xFF1AA6A6)),
            ),
          ),
          const Text(
            'My Health Vitals',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1F3B4D),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: const BoxDecoration(
              color: Color(0xFFE4F4F5),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.headset_mic_outlined,
              color: Color(0xFF1AA6A6),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, String subtitle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1F3B4D),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          subtitle,
          style: const TextStyle(fontSize: 13, color: Color(0xFF788E9B)),
        ),
      ],
    );
  }
}

class TopOfflineBanner extends StatelessWidget {
  const TopOfflineBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: const Color(0xFFE4F4F5),
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Icon(Icons.cloud_off, color: Color(0xFF1AA6A6), size: 16),
          SizedBox(width: 8),
          Text(
            'Offline Mode • Data will sync when connected',
            style: TextStyle(
              color: Color(0xFF1AA6A6),
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

class VitalsGrid extends StatelessWidget {
  const VitalsGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      childAspectRatio: 1.15,
      children: [
        VitalsCard(
          title: 'HEART RATE',
          value: '72 BPM',
          icon: Icons.favorite_border,
          iconBgColor: Colors.red.shade50,
          iconColor: Colors.redAccent,
          badgeText: '~2%',
          badgeColor: Colors.green.shade100,
          badgeTextColor: Colors.green.shade700,
        ),
        VitalsCard(
          title: 'BP',
          value: '120/80',
          icon: Icons.speed,
          iconBgColor: const Color(0xFFE4F4F5),
          iconColor: const Color(0xFF1AA6A6),
          badgeText: 'Normal',
        ),
        VitalsCard(
          title: 'SPO2',
          value: '98%',
          icon: Icons.air,
          iconBgColor: Colors.blue.shade50,
          iconColor: Colors.blueAccent,
          badgeText: 'Optimal',
        ),
        VitalsCard(
          title: 'TEMP',
          value: '36.7°C',
          icon: Icons.thermostat,
          iconBgColor: Colors.orange.shade50,
          iconColor: Colors.orangeAccent,
          badgeText: 'Stable',
        ),
      ],
    );
  }
}

class VitalsCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color iconBgColor;
  final Color iconColor;
  final String badgeText;
  final Color? badgeColor;
  final Color? badgeTextColor;

  const VitalsCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
    required this.iconBgColor,
    required this.iconColor,
    required this.badgeText,
    this.badgeColor,
    this.badgeTextColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFE4F4F5), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: iconBgColor,
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: iconColor, size: 20),
              ),
              if (badgeColor != null)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: badgeColor ?? Colors.transparent,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    badgeText,
                    style: TextStyle(
                      color: badgeTextColor,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                )
              else
                Text(
                  badgeText,
                  style: const TextStyle(
                    color: Color(0xFF788E9B),
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1F3B4D),
                ),
              ),
              const SizedBox(height: 2),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF788E9B),
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class HeartRateTrendCard extends StatelessWidget {
  const HeartRateTrendCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFE4F4F5), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'Heart Rate Trend',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1F3B4D),
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Last 7 days analysis',
                    style: TextStyle(fontSize: 12, color: Color(0xFF788E9B)),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFE4F4F5),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Text(
                  'AVG: 74 BPM',
                  style: TextStyle(
                    color: Color(0xFF1AA6A6),
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 32),
          SizedBox(
            height: 140,
            width: double.infinity,
            child: CustomPaint(painter: HeartRateChartPainter()),
          ),
          const SizedBox(height: 8),
          const ChartXAxisLabels(),
        ],
      ),
    );
  }
}

class ChartXAxisLabels extends StatelessWidget {
  const ChartXAxisLabels({super.key});

  @override
  Widget build(BuildContext context) {
    final days = ['MON', 'TUE', 'WED', 'THU', 'FRI', 'SAT', 'SUN'];
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: days
          .map(
            (day) => Text(
              day,
              style: const TextStyle(
                color: Color(0xFFBAC7CE),
                fontSize: 10,
                fontWeight: FontWeight.bold,
              ),
            ),
          )
          .toList(),
    );
  }
}

class HeartRateChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // Defines heart rate shape pattern resembling the example image.
    final List<double> values = [
      0.2,
      0.8,
      0.6,
      0.2,
      0.7,
      0.2,
      0.5,
      0.6,
      0.1,
      0.0,
      0.9,
      0.3,
      0.1,
      0.7,
    ];

    final paintLine = Paint()
      ..color = const Color(0xFF1AA6A6)
      ..strokeWidth = 3.0
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    final paintFill = Paint()
      ..shader = LinearGradient(
        colors: [
          const Color(0xFF1AA6A6).withOpacity(0.2),
          const Color(0xFF1AA6A6).withOpacity(0.0),
        ],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
      ..style = PaintingStyle.fill;

    Path path = Path();
    Path fillPath = Path();

    double dx = size.width / (values.length - 1);

    // Reverse values so higher is at the top of canvas (0,0 is top left)
    double getY(int index) => size.height - (values[index] * size.height);

    path.moveTo(0, getY(0));
    fillPath.moveTo(0, size.height);
    fillPath.lineTo(0, getY(0));

    // Draw smooth cubic bezier curves between points
    for (int i = 0; i < values.length - 1; i++) {
      double currentX = i * dx;
      double currentY = getY(i);
      double nextX = (i + 1) * dx;
      double nextY = getY(i + 1);

      double controlX1 = currentX + (dx / 2);
      double controlX2 = currentX + (dx / 2);

      path.cubicTo(controlX1, currentY, controlX2, nextY, nextX, nextY);
      fillPath.cubicTo(controlX1, currentY, controlX2, nextY, nextX, nextY);
    }

    fillPath.lineTo(size.width, size.height);
    fillPath.close();

    canvas.drawPath(fillPath, paintFill);
    canvas.drawPath(path, paintLine);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class PrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;

  const PrimaryButton({super.key, required this.text, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed ?? () {},
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF1AA6A6),
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 18),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        elevation: 0,
        splashFactory: InkRipple.splashFactory,
      ),
      child: Text(
        text,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
    );
  }
}

class SecondaryButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;

  const SecondaryButton({super.key, required this.text, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onPressed ?? () {},
      style: OutlinedButton.styleFrom(
        foregroundColor: const Color(0xFF1AA6A6),
        side: const BorderSide(color: Color(0xFF1AA6A6), width: 1.5),
        padding: const EdgeInsets.symmetric(vertical: 18),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        splashFactory: InkRipple.splashFactory,
      ),
      child: Text(
        text,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
    );
  }
}
