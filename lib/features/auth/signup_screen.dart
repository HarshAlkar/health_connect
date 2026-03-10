import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'dart:ui';
import '../asha/asha_home_screen.dart';
import '../patient/patient_home_screen.dart';

class SignupScreen extends StatefulWidget {
  final String selectedRole;

  const SignupScreen({super.key, required this.selectedRole});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  // Common states
  final _formKey = GlobalKey<FormState>();

  // Patient states
  String _selectedGender = 'FEMALE';

  // ASHA states
  final List<String> _villages = ['Rampur', 'Sultanpur'];

  void _handleSignup() {
    if (_formKey.currentState!.validate()) {
      if (widget.selectedRole == 'ASHA Worker') {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => const ASHAHomeScreen()),
        );
      } else {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => const PatientHomeScreen()),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    bool isPatient = widget.selectedRole == 'Patient';

    return Scaffold(
      backgroundColor: const Color(0xFFF7FBFD),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF1F3B4D)),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          isPatient ? 'Patient Signup' : 'ASHA Registration',
          style: const TextStyle(
            color: Color(0xFF1F3B4D),
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.green.withOpacity(0.3)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 6,
                      height: 6,
                      decoration: const BoxDecoration(
                        color: Colors.green,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Text(
                      'ONLINE',
                      style: TextStyle(
                        color: Colors.green,
                        fontWeight: FontWeight.bold,
                        fontSize: 10,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: isPatient ? _buildPatientForm() : _buildASHAForm(),
        ),
      ),
      floatingActionButton: !isPatient
          ? FloatingActionButton(
              onPressed: () {},
              backgroundColor: const Color(0xFFF44336),
              child: const Icon(Icons.emergency, color: Colors.white),
            )
          : null,
    );
  }

  Widget _buildPatientForm() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Progress section
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Text(
                    'Basic info',
                    style: TextStyle(
                      color: Color(0xFF0097A7),
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                  const Icon(
                    Icons.arrow_forward,
                    size: 14,
                    color: Color(0xFF0097A7),
                  ),
                  const Text(
                    ' Family ',
                    style: TextStyle(
                      color: Color(0xFF0097A7),
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                  const Icon(
                    Icons.arrow_forward,
                    size: 14,
                    color: Color(0xFF0097A7),
                  ),
                  const Text(
                    ' Confirm',
                    style: TextStyle(
                      color: Color(0xFF0097A7),
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
              const Text(
                '1 / 3',
                style: TextStyle(
                  color: Color(0xFF788E9B),
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Stack(
            children: [
              Container(
                height: 6,
                decoration: BoxDecoration(
                  color: const Color(0xFFE4F4F5),
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
              Container(
                width: 100,
                height: 6,
                decoration: BoxDecoration(
                  color: const Color(0xFF0097A7),
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          _buildInputLabel('Full Name'),
          _buildTextField(hint: 'Enter full name'),

          const SizedBox(height: 20),
          _buildInputLabel('Phone'),
          _buildTextField(
            hint: '+91 98765 43210',
            suffixIcon: Icons.lock_outline,
            readOnly: true,
          ),

          const SizedBox(height: 20),
          _buildInputLabel('Date of Birth'),
          _buildTextField(
            hint: 'DD / MM / YYYY',
            suffixIcon: Icons.calendar_today_outlined,
          ),

          const SizedBox(height: 20),
          _buildInputLabel('Sex'),
          Row(
            children: [
              Expanded(child: _buildGenderOption('MALE', Icons.male)),
              const SizedBox(width: 12),
              Expanded(child: _buildGenderOption('FEMALE', Icons.female)),
              const SizedBox(width: 12),
              Expanded(child: _buildGenderOption('OTHER', Icons.transgender)),
            ],
          ),

          const SizedBox(height: 20),
          _buildInputLabel('Village'),
          _buildTextField(hint: 'Search village name'),

          const SizedBox(height: 20),
          _buildInputLabel('Family Head Name'),
          _buildTextField(hint: 'Who is the head of family?'),

          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildInputLabel('Aadhaar ID', padding: false),
              const Text(
                'OPTIONAL',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFBAC7CE),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          _buildUploadBox('Upload Aadhaar', 'JPG, PNG or PDF (Max 2MB)'),

          const SizedBox(height: 32),

          ElevatedButton(
            onPressed: _handleSignup,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF0097A7),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 18),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 0,
            ),
            child: const Text(
              'Create Patient Account',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildASHAForm() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'Professional Details',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1F3B4D),
            ),
          ),
          const SizedBox(height: 24),

          _buildInputLabel('Full Name'),
          _buildTextField(hint: 'Enter your full name'),

          const SizedBox(height: 20),
          _buildInputLabel('Phone Number'),
          _buildTextField(hint: '+91 XXXXX XXXXX'),

          const SizedBox(height: 20),
          _buildInputLabel('ASHA ID'),
          _buildTextField(hint: 'Enter unique ASHA ID'),

          const SizedBox(height: 20),
          _buildInputLabel('Coverage Villages'),
          Wrap(
            spacing: 8.0,
            runSpacing: 8.0,
            children: [
              ..._villages.map(
                (v) => Chip(
                  label: Text(
                    v,
                    style: const TextStyle(color: Color(0xFF0097A7)),
                  ),
                  deleteIcon: const Icon(
                    Icons.close,
                    size: 16,
                    color: Color(0xFF0097A7),
                  ),
                  onDeleted: () {},
                  backgroundColor: const Color(0xFFE4F4F5),
                  side: BorderSide.none,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
              ActionChip(
                label: const Text(
                  '+ Add Village',
                  style: TextStyle(color: Color(0xFF788E9B)),
                ),
                backgroundColor: Colors.white,
                side: BorderSide(color: const Color(0xFFE0E8EC)),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                  side: const BorderSide(
                    color: Color(0xFFE0E8EC),
                    style: BorderStyle.solid,
                  ),
                ),
                onPressed: () {},
              ),
            ],
          ),

          const SizedBox(height: 20),
          _buildInputLabel('Experience Notes'),
          TextFormField(
            maxLines: 4,
            decoration: InputDecoration(
              hintText: 'Brief about your previous community work...',
              hintStyle: const TextStyle(color: Color(0xFFBAC7CE)),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: const BorderSide(color: Color(0xFFE0E8EC)),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: const BorderSide(color: Color(0xFFE0E8EC)),
              ),
              contentPadding: const EdgeInsets.all(16),
            ),
          ),

          const SizedBox(height: 24),
          _buildUploadBox(
            'Upload verification document',
            'Govt. ID or Certification (PDF/JPG)',
            iconData: Icons.camera_alt_outlined,
          ),

          const SizedBox(height: 32),

          ElevatedButton(
            onPressed: _handleSignup,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF0097A7),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 18),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 0,
            ),
            child: const Text(
              'Request Verification',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),

          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.info_outline,
                size: 16,
                color: Color(0xFF788E9B),
              ),
              const SizedBox(width: 8),
              const Text(
                'Account verified by admin within 24-48 hrs',
                style: TextStyle(color: Color(0xFF788E9B), fontSize: 13),
              ),
            ],
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildInputLabel(String text, {bool padding = true}) {
    return Padding(
      padding: EdgeInsets.only(bottom: padding ? 8.0 : 0),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: Color(0xFF1F3B4D),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required String hint,
    IconData? suffixIcon,
    bool readOnly = false,
  }) {
    return TextFormField(
      readOnly: readOnly,
      style: const TextStyle(color: Color(0xFF788E9B)),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Color(0xFFBAC7CE)),
        suffixIcon: suffixIcon != null
            ? Icon(suffixIcon, color: const Color(0xFFBAC7CE))
            : null,
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFE0E8EC)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFE0E8EC)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF0097A7)),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
      ),
    );
  }

  Widget _buildGenderOption(String label, IconData icon) {
    bool isSelected = _selectedGender == label;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedGender = label;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFE4F4F5) : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected
                ? const Color(0xFF0097A7)
                : const Color(0xFFE0E8EC),
            width: isSelected ? 1.5 : 1,
          ),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: isSelected
                  ? const Color(0xFF0097A7)
                  : const Color(0xFF1F3B4D),
              size: 24,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: isSelected
                    ? const Color(0xFF0097A7)
                    : const Color(0xFF1F3B4D),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUploadBox(
    String title,
    String subtitle, {
    IconData iconData = Icons.cloud_upload_outlined,
  }) {
    return CustomPaint(
      painter: _DashedBorderPainter(),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 24),
        child: Column(
          children: [
            Icon(iconData, size: 32, color: const Color(0xFF0097A7)),
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Color(0xFF0097A7),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: const TextStyle(fontSize: 12, color: Color(0xFFBAC7CE)),
            ),
          ],
        ),
      ),
    );
  }
}

class _DashedBorderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFBAC7CE)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    const dashWidth = 6.0;
    const dashSpace = 4.0;

    final RRect rrect = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, 0, size.width, size.height),
      const Radius.circular(16),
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
