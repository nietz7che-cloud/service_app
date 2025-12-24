import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class DotIndicator extends StatelessWidget {
  final bool isActive;

  const DotIndicator({super.key, required this.isActive});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: isActive ? 12 : 8,
      height: 8,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isActive
            ? const Color(0xFF00ffff)
            : const Color(0xFF00ffff).withOpacity(0.3),
      ),
    );
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cyberpunk Contact Card',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const ContactCardScreen(),
    );
  }
}

class ContactCardScreen extends StatelessWidget {
  const ContactCardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1a1a2e),
      body: Center(child: const CyberpunkContactCard()),
    );
  }
}

class CyberpunkContactCard extends StatefulWidget {
  const CyberpunkContactCard({super.key});

  @override
  State<CyberpunkContactCard> createState() => _CyberpunkContactCardState();
}

class _CyberpunkContactCardState extends State<CyberpunkContactCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _glowAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);

    _glowAnimation = Tween<double>(
      begin: 0.3,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 380,
      height: 680,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(40),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF1a0a2e), Color(0xFF0f0520), Color(0xFF1a0a2e)],
        ),
      ),
      child: Stack(
        children: [
          // Animated background glow
          AnimatedBuilder(
            animation: _glowAnimation,
            builder: (context, child) {
              return Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(40),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(
                        0xFF00ffff,
                      ).withOpacity(0.1 * _glowAnimation.value),
                      blurRadius: 60,
                      spreadRadius: 10,
                    ),
                    BoxShadow(
                      color: const Color(
                        0xFFff006e,
                      ).withOpacity(0.1 * _glowAnimation.value),
                      blurRadius: 60,
                      spreadRadius: 10,
                    ),
                  ],
                ),
              );
            },
          ),
          // Main card content
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                border: Border.all(
                  width: 2,
                  color: const Color(0xFF00ffff).withOpacity(0.3),
                ),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    const Color(0xFF1a1a2e).withOpacity(0.8),
                    const Color(0xFF16162a).withOpacity(0.8),
                  ],
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF00ffff).withOpacity(0.2),
                    blurRadius: 20,
                    spreadRadius: 1,
                  ),
                ],
              ),
              child: Stack(
                children: [
                  // Corner decorations
                  const Positioned(
                    top: 0,
                    left: 0,
                    child: CustomPaint(
                      size: Size(40, 40),
                      painter: CornerPainter(isTopLeft: true),
                    ),
                  ),
                  const Positioned(
                    top: 0,
                    right: 0,
                    child: CustomPaint(
                      size: Size(40, 40),
                      painter: CornerPainter(isTopRight: true),
                    ),
                  ),
                  const Positioned(
                    bottom: 0,
                    left: 0,
                    child: CustomPaint(
                      size: Size(40, 40),
                      painter: CornerPainter(isBottomLeft: true),
                    ),
                  ),
                  const Positioned(
                    bottom: 0,
                    right: 0,
                    child: CustomPaint(
                      size: Size(40, 40),
                      painter: CornerPainter(isBottomRight: true),
                    ),
                  ),
                  // Content
                  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Avatar
                        Container(
                          width: 100,
                          height: 100,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: const LinearGradient(
                              colors: [Color(0xFF00ffff), Color(0xFFff006e)],
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFF00ffff).withOpacity(0.5),
                                blurRadius: 20,
                                spreadRadius: 2,
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              const SizedBox(height: 3),
                              ClipOval(
                                child: Image.asset(
                                  'images/sliman.jpg',
                                  width: 94,
                                  height: 94,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),
                        // Name
                        const Text(
                          'Nietz7che',
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF00ffff),
                            letterSpacing: 1,
                          ),
                        ),
                        const SizedBox(height: 8),
                        // Title
                        Text(
                          'MOBILE DEVELOPER',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: const Color(0xFF00ffff).withOpacity(0.6),
                            letterSpacing: 3,
                          ),
                        ),
                        const SizedBox(height: 40),
                        // Contact Info
                        const ContactInfoRow(
                          icon: Icons.email_outlined,
                          label: 'EMAIL',
                          value: 'slimanabdellaoui53@gmail.com',
                        ),
                        const SizedBox(height: 20),
                        const ContactInfoRow(
                          icon: Icons.phone_outlined,
                          label: 'PHONE',
                          value: '+213 664 199 293',
                        ),
                        const SizedBox(height: 20),
                        const ContactInfoRow(
                          icon: Icons.location_on_outlined,
                          label: 'LOCATION',
                          value: 'Ghardaia, DZ',
                        ),
                        const SizedBox(height: 20),
                        const ContactInfoRow(
                          icon: Icons.language_outlined,
                          label: 'WEBSITE',
                          value: 'nietz7che.netlify.app',
                        ),
                        const SizedBox(height: 40),
                        // Dots indicator
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: const [
                            DotIndicator(isActive: true),
                            SizedBox(width: 8),
                            DotIndicator(isActive: false),
                            SizedBox(width: 8),
                            DotIndicator(isActive: false),
                          ],
                        ),
                      ],
                    ), // Column
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ContactInfoRow extends StatefulWidget {
  final IconData icon;
  final String label;
  final String value;

  const ContactInfoRow({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  State<ContactInfoRow> createState() => _ContactInfoRowState();
}

class _ContactInfoRowState extends State<ContactInfoRow> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: _isHovered
              ? const Color(0xFF00ffff).withOpacity(0.1)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: const Color(0xFF00ffff).withOpacity(0.2),
            width: 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: const Color(0xFF00ffff).withOpacity(0.15),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                widget.icon,
                size: 20,
                color: const Color(0xFF00ffff),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.label,
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                      color: const Color(0xFF00ffff).withOpacity(0.6),
                      letterSpacing: 2,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    widget.value,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CornerPainter extends CustomPainter {
  final bool isTopLeft;
  final bool isTopRight;
  final bool isBottomLeft;
  final bool isBottomRight;

  const CornerPainter({
    this.isTopLeft = false,
    this.isTopRight = false,
    this.isBottomLeft = false,
    this.isBottomRight = false,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFff006e).withOpacity(0.6)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    final path = Path();

    if (isTopLeft) {
      path.moveTo(0, 15);
      path.lineTo(0, 0);
      path.lineTo(15, 0);
    } else if (isTopRight) {
      path.moveTo(size.width - 15, 0);
      path.lineTo(size.width, 0);
      path.lineTo(size.width, 15);
    } else if (isBottomLeft) {
      path.moveTo(0, size.height - 15);
      path.lineTo(0, size.height);
      path.lineTo(15, size.height);
    } else if (isBottomRight) {
      path.moveTo(size.width - 15, size.height);
      path.lineTo(size.width, size.height);
      path.lineTo(size.width, size.height - 15);
    }

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
