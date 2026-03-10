import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';

class VideoConsultationScreen extends StatefulWidget {
  final String doctorName;
  final String specialty;

  const VideoConsultationScreen({
    super.key,
    this.doctorName = 'Dr. Sarah Jenkins',
    this.specialty = 'Cardiologist',
  });

  @override
  State<VideoConsultationScreen> createState() =>
      _VideoConsultationScreenState();
}

class _VideoConsultationScreenState extends State<VideoConsultationScreen> {
  bool isJoined = false;
  bool shareVitals = true;
  bool isLowNetwork = false;
  Timer? networkCheckTimer;

  @override
  void initState() {
    super.initState();
    // Simulate a network check every 5 seconds.
    // In a real app, this would listen to a WebRTC stats stream or connectivity package.
    networkCheckTimer = Timer.periodic(const Duration(seconds: 10), (timer) {
      if (isJoined && !isLowNetwork) {
        // Simulating a network drop after some time in the call
        setState(() {
          isLowNetwork = true;
        });

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Low network detected. Switching to Chat...'),
            backgroundColor: Colors.orange,
            duration: Duration(seconds: 3),
          ),
        );

        // Auto navigate or switch view to chat.
        // For demonstration, we'll swap the video feed with a chat interface placeholder.
      }
    });
  }

  @override
  void dispose() {
    networkCheckTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: isLowNetwork ? _buildChatFallback() : _buildVideoUI(),
    );
  }

  Widget _buildVideoUI() {
    return Stack(
      children: [
        // 1. Full Screen Video Background (Doctor)
        Positioned.fill(
          child: Image.network(
            'https://images.unsplash.com/photo-1559839734-2b71ea197ec2?q=80&w=800&auto=format&fit=crop', // Doctor Placeholder
            fit: BoxFit.cover,
            color: Colors.black.withOpacity(
              0.4,
            ), // Darken slightly for readability
            colorBlendMode: BlendMode.darken,
          ),
        ),

        // 2. Top Header
        SafeArea(
          child: Align(
            alignment: Alignment.topCenter,
            child: VideoHeader(
              doctorName: widget.doctorName,
              specialty: widget.specialty,
            ),
          ),
        ),

        // 3. Center Connection Status (Visible before joining)
        if (!isJoined)
          Center(
            child: ConnectionStatus(
              onJoinCall: () {
                setState(() {
                  isJoined = true;
                });
              },
            ),
          ),

        // 4. Patient Preview (Visible after joining)
        if (isJoined)
          Positioned(
            right: 20,
            bottom: 220, // Just above the bottom controls
            child: const PatientPreview(),
          ),

        // 5. Bottom Control Panel Container (Glassmorphism)
        Positioned(
          left: 16,
          right: 16,
          bottom: 24, // Slight padding from bottom
          child: GlassmorphismPanel(
            shareVitals: shareVitals,
            onVitalsToggle: (val) {
              setState(() {
                shareVitals = val;
              });
            },
            onEndCall: () {
              Navigator.of(context).pop();
            },
            onChat: () {
              // Manual switch to chat
              setState(() {
                isLowNetwork = true;
              });
            },
          ),
        ),
      ],
    );
  }

  // Fallback UI when network is low
  Widget _buildChatFallback() {
    return SafeArea(
      child: Column(
        children: [
          VideoHeader(
            doctorName: widget.doctorName,
            specialty: widget.specialty,
            isChatMode: true,
          ),
          Container(
            padding: const EdgeInsets.all(12),
            color: Colors.orange.withOpacity(0.2),
            width: double.infinity,
            child: const Text(
              'Switched to chat due to low network connection.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.orangeAccent,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: const [
                Align(
                  alignment: Alignment.centerLeft,
                  child: ChatBubble(
                    text: 'Hello, are you still there?',
                    isDoctor: true,
                  ),
                ),
                SizedBox(height: 10),
                Align(
                  alignment: Alignment.centerRight,
                  child: ChatBubble(
                    text: 'Yes, my video dropped. Let\'s continue in chat.',
                    isDoctor: false,
                  ),
                ),
              ],
            ),
          ),
          const ChatInputBox(),
        ],
      ),
    );
  }
}

class VideoHeader extends StatelessWidget {
  final String doctorName;
  final String specialty;
  final bool isChatMode;

  const VideoHeader({
    super.key,
    required this.doctorName,
    required this.specialty,
    this.isChatMode = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.of(context).pop(),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  doctorName,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  '$specialty • ${isChatMode ? 'Chat' : 'Video Consultation'}',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.8),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          // Recording / Time Indicator
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.4),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white.withOpacity(0.2)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: Color(0xFFFF4D4F),
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 6),
                const Text(
                  '00:12:45',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ConnectionStatus extends StatelessWidget {
  final VoidCallback onJoinCall;

  const ConnectionStatus({super.key, required this.onJoinCall});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Circular Video Icon inside a ring
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFF1AA6A6), width: 3),
              color: const Color(0xFF1AA6A6).withOpacity(0.2),
            ),
            child: const Icon(
              Icons.videocam_outlined,
              color: Color(0xFF1AA6A6),
              size: 32,
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Doctor is connecting...',
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Please stay on this screen. We are establishing a secure encrypted connection.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white70, fontSize: 14, height: 1.4),
          ),
          const SizedBox(height: 32),
          JoinCallButton(onPressed: onJoinCall),
        ],
      ),
    );
  }
}

class JoinCallButton extends StatelessWidget {
  final VoidCallback onPressed;

  const JoinCallButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF1AA6A6),
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        elevation: 0,
      ),
      child: const Text(
        'Join Call',
        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
    );
  }
}

class PatientPreview extends StatelessWidget {
  const PatientPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 110,
      height: 160,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
        border: Border.all(color: Colors.white.withOpacity(0.2), width: 2),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: Image.network(
          'https://images.unsplash.com/photo-1547425260-76bcadfb4f2c?q=80&w=400&auto=format&fit=crop', // Patient Placeholder
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}

class GlassmorphismPanel extends StatelessWidget {
  final bool shareVitals;
  final ValueChanged<bool> onVitalsToggle;
  final VoidCallback onEndCall;
  final VoidCallback onChat;

  const GlassmorphismPanel({
    super.key,
    required this.shareVitals,
    required this.onVitalsToggle,
    required this.onEndCall,
    required this.onChat,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.4), // Dark semi-transparent
            border: Border.all(color: Colors.white.withOpacity(0.1)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              VitalsToggleCard(
                shareVitals: shareVitals,
                onChanged: onVitalsToggle,
              ),
              const SizedBox(height: 24),
              CallControls(onEndCall: onEndCall, onChat: onChat),
            ],
          ),
        ),
      ),
    );
  }
}

class VitalsToggleCard extends StatelessWidget {
  final bool shareVitals;
  final ValueChanged<bool> onChanged;

  const VitalsToggleCard({
    super.key,
    required this.shareVitals,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: const Color(0xFF1AA6A6).withOpacity(0.2),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(
            Icons.monitor_heart_outlined,
            color: Color(0xFF1AA6A6),
            size: 24,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Share Live Vitals',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                'Apple Watch connected',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.7),
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
        Switch(
          value: shareVitals,
          onChanged: onChanged,
          activeColor: Colors.white,
          activeTrackColor: const Color(0xFF1AA6A6),
          inactiveThumbColor: Colors.grey.shade400,
          inactiveTrackColor: Colors.white.withOpacity(0.2),
        ),
      ],
    );
  }
}

class CallControls extends StatelessWidget {
  final VoidCallback onEndCall;
  final VoidCallback onChat;

  const CallControls({
    super.key,
    required this.onEndCall,
    required this.onChat,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        _buildControlButton(icon: Icons.mic_off_outlined, label: 'Mute'),
        _buildControlButton(icon: Icons.videocam_outlined, label: 'Camera'),
        _buildControlButton(
          icon: Icons.chat_bubble_outline,
          label: 'Chat',
          onTap: onChat,
        ),
        EndCallButton(onPressed: onEndCall),
      ],
    );
  }

  Widget _buildControlButton({
    required IconData icon,
    required String label,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.15),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: Colors.white, size: 24),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 11,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class EndCallButton extends StatelessWidget {
  final VoidCallback onPressed;

  const EndCallButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              color: Color(0xFFFF4D4F), // Red
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Color(0x66FF4D4F),
                  blurRadius: 10,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: const Icon(
              Icons.call_end,
              color: Colors.white,
              size: 24,
            ), // Standard end call icon
          ),
          const SizedBox(height: 8),
          const Text(
            'End Call',
            style: TextStyle(
              color: Color(0xFFFF4D4F),
              fontSize: 11,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

// -------------------------
// Mock Chat Fallback Items
// -------------------------

class ChatBubble extends StatelessWidget {
  final String text;
  final bool isDoctor;

  const ChatBubble({super.key, required this.text, required this.isDoctor});

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(
        maxWidth: MediaQuery.of(context).size.width * 0.75,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: isDoctor ? const Color(0xFFE4F4F5) : const Color(0xFF1AA6A6),
        borderRadius: BorderRadius.only(
          topLeft: const Radius.circular(16),
          topRight: const Radius.circular(16),
          bottomLeft: Radius.circular(isDoctor ? 4 : 16),
          bottomRight: Radius.circular(isDoctor ? 16 : 4),
        ),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: isDoctor ? const Color(0xFF1F3B4D) : Colors.white,
          fontSize: 14,
        ),
      ),
    );
  }
}

class ChatInputBox extends StatelessWidget {
  const ChatInputBox({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Colors.grey.shade200)),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Type a message...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.grey.shade100,
                contentPadding: const EdgeInsets.symmetric(horizontal: 16),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: const BoxDecoration(
              color: Color(0xFF1AA6A6),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.send, color: Colors.white, size: 20),
          ),
        ],
      ),
    );
  }
}
