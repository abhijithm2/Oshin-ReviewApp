import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:math';

import 'package:review_app/widgets/customer_registration.dart';
import 'package:review_app/widgets/primary_button.dart';

class ThankYouWidget extends StatefulWidget {
  final VoidCallback? onDone;

  const ThankYouWidget({Key? key, this.onDone}) : super(key: key);

  @override
  State<ThankYouWidget> createState() => _ThankYouWidgetState();
}

class _ThankYouWidgetState extends State<ThankYouWidget>
    with TickerProviderStateMixin {
  late AnimationController _scaleController;
  late AnimationController _confettiController;
  late Animation<double> _scaleAnimation;
  final List<ConfettiParticle> _confetti = [];
  final Random _random = Random();

  @override
  void initState() {
    super.initState();

    // Scale animation for card
    _scaleController = AnimationController(
      duration: const Duration(milliseconds: 1400),
      vsync: this,
    );
    _scaleAnimation = CurvedAnimation(
      parent: _scaleController,
      curve: Curves.elasticOut,
    );

    // Confetti animation
    _confettiController = AnimationController(
      duration: const Duration(seconds: 4),
      vsync: this,
    )..repeat();

    _generateConfetti();
    _scaleController.forward();
  }

  void _generateConfetti() {
    for (int i = 0; i < 150; i++) {
      // Increased number of particles
      _confetti.add(
        ConfettiParticle(
          startX:
              _random.nextDouble() * 1.5 -
              0.25, // Wider distribution (-0.25 to 1.25)
          delay: _random.nextDouble() * 1.0, // Longer delay range
          duration: 3 + _random.nextDouble() * 3, // Longer duration
          size: 6 + _random.nextDouble() * 12, // More size variation
          rotation: _random.nextDouble() * 2 * pi,
          colorIndex: _random.nextInt(6), // More color options
          swing: _random.nextDouble() * 4 - 2, // Side-to-side movement
        ),
      );
    }
  }

  void onSubmit() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const RegUserFormWidget()),
      (route) => false, // Remove all previous routes
    );
  }

  @override
  void dispose() {
    _scaleController.dispose();
    _confettiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFCECDA),
      body: Stack(
        children: [
          // Confetti Layer - Full screen
          AnimatedBuilder(
            animation: _confettiController,
            builder: (context, child) {
              return CustomPaint(
                size: Size.infinite,
                painter: ConfettiPainter(
                  particles: _confetti,
                  progress: _confettiController.value,
                ),
              );
            },
          ),

          // Main Content
          Center(
            child: ScaleTransition(
              scale: _scaleAnimation,
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Container(
                  constraints: const BoxConstraints(maxWidth: 400),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 10,
                        spreadRadius: 5,
                      ),
                    ],
                  ),
                  child: Stack(
                    children: [
                      // Main content
                      Padding(
                        padding: const EdgeInsets.all(32.0),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // Success Icon - No background
                            _buildSmileIcon(),

                            const SizedBox(height: 24),

                            // Thank You Text
                            Text(
                              'Thank You!',
                              style: GoogleFonts.playfairDisplay(
                                fontSize: 36,
                                fontWeight: FontWeight.w600,
                                color: const Color(0xFF64092F),
                              ),
                            ),
                            const SizedBox(height: 16),

                            const Text(
                              'Your submission has been received successfully',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.grey,
                              ),
                            ),

                            const SizedBox(height: 32),

                            // Done Button - No background box
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                              ),
                              child: MyButton(
                                text: "Done",
                                onPressed:
                                    widget.onDone ??
                                    () {
                                      // Fallback navigation
                                      Navigator.pushAndRemoveUntil(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) =>
                                              const RegUserFormWidget(),
                                        ),
                                        (route) => false,
                                      );
                                    },
                              ),
                            ),

                            const SizedBox(height: 16),

                            // Divider
                            Container(
                              width: 80,
                              height: 4,
                              decoration: BoxDecoration(
                                color: const Color(0xFF64092F),
                                borderRadius: BorderRadius.circular(2),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSmileIcon() {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: const Duration(milliseconds: 1000),
      curve: Curves.elasticOut,
      builder: (context, value, child) {
        return Transform.scale(
          scale: value,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Smiley Face Container
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      const Color(0xFFFFD700).withOpacity(0.8),
                      const Color(0xFFFF6B35).withOpacity(0.8),
                    ],
                  ),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFFF6B35).withOpacity(0.4),
                      blurRadius: 20,
                      spreadRadius: 5,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: CustomPaint(painter: SmilePainter(progress: value)),
              ),

              // Sparkle effects
              Positioned(
                top: 8,
                right: 8,
                child: Transform.rotate(
                  angle: value * 2 * pi,
                  child: Icon(
                    Icons.auto_awesome,
                    size: 20,
                    color: Colors.white.withOpacity(0.8),
                  ),
                ),
              ),
              Positioned(
                bottom: 8,
                left: 8,
                child: Transform.rotate(
                  angle: -value * 2 * pi,
                  child: Icon(
                    Icons.auto_awesome,
                    size: 16,
                    color: Colors.white.withOpacity(0.8),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class CoolPainter extends CustomPainter {
  final double progress;

  CoolPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2.5;

    // Face outline
    final outlinePaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4.0;

    canvas.drawCircle(center, radius, outlinePaint);

    // Sunglasses
    final glassesPaint = Paint()
      ..color = const Color(0xFF212121)
      ..style = PaintingStyle.fill;

    final leftLens = Rect.fromCenter(
      center: Offset(center.dx - radius * 0.2, center.dy - radius * 0.1),
      width: radius * 0.35,
      height: radius * 0.2,
    );
    final rightLens = Rect.fromCenter(
      center: Offset(center.dx + radius * 0.2, center.dy - radius * 0.1),
      width: radius * 0.35,
      height: radius * 0.2,
    );

    canvas.drawRRect(
      RRect.fromRectAndRadius(leftLens, const Radius.circular(10)),
      glassesPaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(rightLens, const Radius.circular(10)),
      glassesPaint,
    );

    // Bridge of glasses
    final bridgePaint = Paint()
      ..color = const Color(0xFF212121)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 8.0;

    canvas.drawLine(
      Offset(center.dx - radius * 0.02, center.dy - radius * 0.1),
      Offset(center.dx + radius * 0.02, center.dy - radius * 0.1),
      bridgePaint,
    );

    // Cool smile
    final smilePaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.0
      ..strokeCap = StrokeCap.round;

    final smilePath = Path()
      ..moveTo(center.dx - radius * 0.25, center.dy + radius * 0.15)
      ..quadraticBezierTo(
        center.dx,
        center.dy + radius * 0.3,
        center.dx + radius * 0.25,
        center.dy + radius * 0.15,
      );

    canvas.drawPath(smilePath, smilePaint);
  }

  @override
  bool shouldRepaint(CoolPainter oldDelegate) =>
      progress != oldDelegate.progress;
}

class SmilePainter extends CustomPainter {
  final double progress;

  SmilePainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2.5;

    // Draw face with gradient fill
    final facePaint = Paint()
      ..shader = RadialGradient(
        center: Alignment.center,
        radius: 0.8,
        colors: [const Color(0xFFFFD700), const Color(0xFFFF6B35)],
      ).createShader(Rect.fromCircle(center: center, radius: radius))
      ..style = PaintingStyle.fill;

    canvas.drawCircle(center, radius, facePaint);

    // Draw face outline
    final outlinePaint = Paint()
      ..color = const Color(0xFF64092F)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.0
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, outlinePaint);

    // Draw eyes
    final eyePaint = Paint()
      ..color = const Color(0xFF64092F)
      ..style = PaintingStyle.fill;

    final leftEyePos = Offset(
      center.dx - radius * 0.3,
      center.dy - radius * 0.15,
    );
    final rightEyePos = Offset(
      center.dx + radius * 0.3,
      center.dy - radius * 0.15,
    );

    // Animated eye blink
    final eyeScale = progress < 0.5 ? progress * 2 : 1.0;
    canvas.drawOval(
      Rect.fromCenter(center: leftEyePos, width: 12 * eyeScale, height: 16),
      eyePaint,
    );
    canvas.drawOval(
      Rect.fromCenter(center: rightEyePos, width: 12 * eyeScale, height: 16),
      eyePaint,
    );

    // Draw smile with animation
    final smilePaint = Paint()
      ..color = const Color(0xFF64092F)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.0
      ..strokeCap = StrokeCap.round;

    final smileRect = Rect.fromCenter(
      center: Offset(center.dx, center.dy + radius * 0.2),
      width: radius * 0.6 * progress,
      height: radius * 0.4 * progress,
    );

    final smile = Path()..arcTo(smileRect, 0, pi * progress, false);

    canvas.drawPath(smile, smilePaint);

    // Draw blush cheeks
    final blushPaint = Paint()
      ..color = const Color(0xFFFF8FA3).withOpacity(0.3 * progress)
      ..style = PaintingStyle.fill;

    canvas.drawCircle(
      Offset(center.dx - radius * 0.4, center.dy + radius * 0.1),
      radius * 0.15,
      blushPaint,
    );
    canvas.drawCircle(
      Offset(center.dx + radius * 0.4, center.dy + radius * 0.1),
      radius * 0.15,
      blushPaint,
    );
  }

  @override
  bool shouldRepaint(SmilePainter oldDelegate) =>
      progress != oldDelegate.progress;
}

class ConfettiParticle {
  final double startX;
  final double delay;
  final double duration;
  final double size;
  final double rotation;
  final int colorIndex;
  final double swing;

  ConfettiParticle({
    required this.startX,
    required this.delay,
    required this.duration,
    required this.size,
    required this.rotation,
    required this.colorIndex,
    required this.swing,
  });
}

class ConfettiPainter extends CustomPainter {
  final List<ConfettiParticle> particles;
  final double progress;

  ConfettiPainter({required this.particles, required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    for (var particle in particles) {
      final adjustedProgress = (progress - particle.delay).clamp(0.0, 1.0);
      if (adjustedProgress <= 0) continue;

      // Calculate position with swinging motion
      final t = adjustedProgress;
      final x =
          particle.startX * size.width + sin(t * pi * 4) * particle.swing * 20;
      final y = t * size.height;

      // Fade in and out
      final opacity = (1 - (t - 0.7).clamp(0.0, 0.3) * 3.33) * 0.9;

      final paint = Paint()
        ..color = _getColor(particle.colorIndex).withOpacity(opacity);

      canvas.save();
      canvas.translate(x, y);
      canvas.rotate(particle.rotation + t * 8 * pi);

      // Different shapes based on color index
      switch (particle.colorIndex % 4) {
        case 0:
          // Circle
          canvas.drawCircle(Offset.zero, particle.size / 2, paint);
          break;
        case 1:
          // Square
          canvas.drawRect(
            Rect.fromCenter(
              center: Offset.zero,
              width: particle.size,
              height: particle.size,
            ),
            paint,
          );
          break;
        case 2:
          // Triangle
          final path = Path()
            ..moveTo(0, -particle.size / 2)
            ..lineTo(particle.size / 2, particle.size / 2)
            ..lineTo(-particle.size / 2, particle.size / 2)
            ..close();
          canvas.drawPath(path, paint);
          break;
        case 3:
          // Diamond
          canvas.drawRect(
            Rect.fromCenter(
              center: Offset.zero,
              width: particle.size,
              height: particle.size,
            ),
            paint,
          );
          canvas.rotate(pi / 4);
          break;
      }

      canvas.restore();
    }
  }

  Color _getColor(int index) {
    switch (index % 6) {
      case 0:
        return const Color(0xFF64092F); // Dark purple
      case 1:
        return const Color(0xFFFF6B35); // Orange
      case 2:
        return const Color(0xFFFFD700); // Gold
      case 3:
        return const Color(0xFF4ECDC4); // Teal
      case 4:
        return const Color(0xFF45B7D1); // Blue
      case 5:
        return const Color(0xFF96CEB4); // Mint green
      default:
        return const Color(0xFF64092F);
    }
  }

  @override
  bool shouldRepaint(ConfettiPainter oldDelegate) => true;
}
