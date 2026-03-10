import 'package:flutter/material.dart';
import 'video_consultation_screen.dart';

class DoctorsScreen extends StatelessWidget {
  const DoctorsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7F8),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF4F7F8),
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF1AA6A6)),
          onPressed: () {
            // Can be modified to switch tabs externally or pop if pushed
            Navigator.of(context).maybePop();
          },
        ),
        title: const Text(
          'Consult a Doctor',
          style: TextStyle(
            color: Color(0xFF1F3B4D),
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Color(0xFF1AA6A6)),
            onPressed: () {},
          ),
        ],
      ),
      body: CustomScrollView(
        slivers: [
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
              child: OfflineBanner(),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 20.0,
                vertical: 8.0,
              ),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: const [
                    FilterChipButton(label: 'Nearby'),
                    SizedBox(width: 12),
                    FilterChipButton(label: 'Online Now'),
                    SizedBox(width: 12),
                    FilterChipButton(label: 'Specialist'),
                  ],
                ),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                DoctorCard(
                  name: 'Dr. Sarah Jenkins',
                  specialty: 'Cardiologist',
                  status: 'ONLINE',
                  isOnline: true,
                  rating: '4.8',
                  primaryActionText: 'Video Call',
                  primaryActionIcon: Icons.videocam_outlined,
                  secondaryActionText: 'Book Appt',
                  avatarUrl: 'https://i.pravatar.cc/150?u=sarah',
                  onPrimaryActionPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => const VideoConsultationScreen(
                          doctorName: 'Dr. Sarah Jenkins',
                          specialty: 'Cardiologist',
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 16),
                const DoctorCard(
                  name: 'Dr. Anita Rao',
                  specialty: 'General Medicine',
                  status: 'AWAY',
                  isOnline: false,
                  rating: '4.5',
                  primaryActionText: 'Chat',
                  primaryActionIcon: Icons.chat_bubble_outline,
                  secondaryActionText: 'Book Appt',
                  avatarUrl: 'https://i.pravatar.cc/150?u=anita',
                ),
                const SizedBox(height: 80), // Spacer for FAB
              ]),
            ),
          ),
        ],
      ),
      floatingActionButton: const FloatingSOSButton(),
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
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFF1AA6A6).withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                'Offline',
                style: TextStyle(
                  color: Color(0xFF1AA6A6),
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              Icon(Icons.wifi_off, color: Color(0xFF1AA6A6), size: 18),
            ],
          ),
          const SizedBox(height: 12),
          // Progress pseudo-bar
          Container(
            height: 4,
            width: double.infinity,
            decoration: BoxDecoration(
              color: const Color(0xFF1AA6A6).withOpacity(0.2),
              borderRadius: BorderRadius.circular(2),
            ),
            child: FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: 0.95, // Matches the mock design extent
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF1AA6A6),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'You are currently offline. Some features may be limited.',
            style: TextStyle(color: Color(0xFF788E9B), fontSize: 13),
          ),
        ],
      ),
    );
  }
}

class FilterChipButton extends StatelessWidget {
  final String label;

  const FilterChipButton({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFE4F4F5),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: Color(0xFF1AA6A6),
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
          const SizedBox(width: 4),
          const Icon(
            Icons.keyboard_arrow_down,
            color: Color(0xFF1AA6A6),
            size: 18,
          ),
        ],
      ),
    );
  }
}

class RatingBadge extends StatelessWidget {
  final String rating;
  const RatingBadge({super.key, required this.rating});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF8E1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.star_outline, color: Color(0xFFFFC107), size: 14),
          const SizedBox(width: 4),
          Text(
            rating,
            style: const TextStyle(
              color: Color(0xFFFFC107),
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}

class DoctorCard extends StatelessWidget {
  final String name;
  final String specialty;
  final String status;
  final bool isOnline;
  final String rating;
  final String primaryActionText;
  final IconData primaryActionIcon;
  final String secondaryActionText;
  final String avatarUrl;

  const DoctorCard({
    super.key,
    required this.name,
    required this.specialty,
    required this.status,
    required this.isOnline,
    required this.rating,
    required this.primaryActionText,
    required this.primaryActionIcon,
    required this.secondaryActionText,
    required this.avatarUrl,
    this.onPrimaryActionPressed,
  });

  final VoidCallback? onPrimaryActionPressed;

  @override
  Widget build(BuildContext context) {
    final statusColor = isOnline
        ? const Color(0xFF1ABC9C)
        : const Color(0xFF788E9B);

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  CircleAvatar(
                    radius: 36,
                    backgroundColor: Colors.grey.shade200,
                    backgroundImage: NetworkImage(avatarUrl),
                  ),
                  if (isOnline)
                    Positioned(
                      bottom: 2,
                      right: 4,
                      child: Container(
                        width: 14,
                        height: 14,
                        decoration: BoxDecoration(
                          color: const Color(0xFF1ABC9C),
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 2),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          status,
                          style: TextStyle(
                            color: statusColor,
                            fontWeight: FontWeight.bold,
                            fontSize: 10,
                            letterSpacing: 0.5,
                          ),
                        ),
                        RatingBadge(rating: rating),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      name,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1F3B4D),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      specialty,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xFF788E9B),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: PrimaryButton(
                  text: primaryActionText,
                  icon: primaryActionIcon,
                  isOnline: isOnline,
                  onPressed: onPrimaryActionPressed,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(child: SecondaryButton(text: secondaryActionText)),
            ],
          ),
        ],
      ),
    );
  }
}

class PrimaryButton extends StatelessWidget {
  final String text;
  final IconData? icon;
  final bool isOnline;

  const PrimaryButton({
    super.key,
    required this.text,
    this.icon,
    this.isOnline = true,
    this.onPressed,
  });

  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed ?? () {},
      style: ElevatedButton.styleFrom(
        backgroundColor: isOnline
            ? const Color(0xFF1AA6A6)
            : const Color(0xFFE4F4F5),
        foregroundColor: isOnline ? Colors.white : const Color(0xFF1AA6A6),
        elevation: 0,
        padding: const EdgeInsets.symmetric(vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (icon != null) ...[Icon(icon, size: 16), const SizedBox(width: 6)],
          Text(
            text,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}

class SecondaryButton extends StatelessWidget {
  final String text;
  const SecondaryButton({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: () {},
      style: OutlinedButton.styleFrom(
        foregroundColor: const Color(0xFF1AA6A6),
        side: const BorderSide(color: Color(0xFF1AA6A6), width: 1.5),
        padding: const EdgeInsets.symmetric(vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      child: Text(
        text,
        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
      ),
    );
  }
}

class FloatingSOSButton extends StatelessWidget {
  const FloatingSOSButton({super.key});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: () {},
      backgroundColor: const Color(0xFFF44336),
      elevation: 8,
      child: const Icon(Icons.emergency, color: Colors.white, size: 28),
    );
  }
}
