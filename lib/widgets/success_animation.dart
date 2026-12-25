import 'dart:math';
import 'package:flutter/material.dart';

class SuccessAnimation extends StatefulWidget {
  final VoidCallback onComplete;

  const SuccessAnimation({super.key, required this.onComplete});

  @override
  State<SuccessAnimation> createState() => _SuccessAnimationState();
}

class _SuccessAnimationState extends State<SuccessAnimation>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late List<ConfettiParticle> particles;
  final Random random = Random();

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    );

    particles = List.generate(60, (_) => ConfettiParticle(random));

    _controller.forward().then((_) {
      widget.onComplete();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return CustomPaint(
          size: Size.infinite,
          painter: ConfettiPainter(
            particles: particles,
            progress: _controller.value,
          ),
        );
      },
    );
  }
}

class ConfettiParticle {
  final Random random;
  late double x;
  late double y;
  late double vx;
  late double vy;
  late double rotation;
  late double rotationSpeed;
  late Color color;
  late double size;
  late double gravity;
  late double opacity;

  ConfettiParticle(this.random) {
    x = random.nextDouble();
    y = -0.1 - random.nextDouble() * 0.3;
    vx = (random.nextDouble() - 0.5) * 0.003;
    vy = random.nextDouble() * 0.002 + 0.001;
    rotation = random.nextDouble() * 360;
    rotationSpeed = (random.nextDouble() - 0.5) * 10;
    color = [
      Colors.red,
      Colors.green,
      Colors.blue,
      Colors.yellow,
      Colors.purple,
      Colors.orange,
      Colors.pink,
      Colors.cyan,
    ][random.nextInt(8)];
    size = random.nextDouble() * 8 + 4;
    gravity = random.nextDouble() * 0.0005 + 0.0002;
    opacity = 1.0;
  }
}

class ConfettiPainter extends CustomPainter {
  final List<ConfettiParticle> particles;
  final double progress;

  ConfettiPainter({required this.particles, required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    for (var p in particles) {
      final currentX = p.x * size.width + p.vx * size.width * progress * 100;
      final currentY = p.y * size.height +
          p.vy * size.height * progress * 100 +
          0.5 * p.gravity * size.height * progress * progress * 10000;
      final currentRotation = p.rotation + p.rotationSpeed * progress * 100;
      final currentOpacity = (1.0 - progress).clamp(0.0, 1.0);

      if (currentY > size.height + 20) continue;

      final paint = Paint()
        ..color = p.color.withValues(alpha: currentOpacity)
        ..style = PaintingStyle.fill;

      canvas.save();
      canvas.translate(currentX, currentY);
      canvas.rotate(currentRotation * pi / 180);
      canvas.drawRect(
        Rect.fromCenter(
            center: Offset.zero, width: p.size, height: p.size * 0.6),
        paint,
      );
      canvas.restore();
    }

    // Draw success text
    if (progress > 0.2) {
      final textOpacity = ((progress - 0.2) / 0.3).clamp(0.0, 1.0);
      final textPainter = TextPainter(
        text: TextSpan(
          text: 'PARABÉNS!',
          style: TextStyle(
            fontSize: 48,
            fontWeight: FontWeight.bold,
            color: Colors.white.withValues(alpha: textOpacity),
            shadows: [
              Shadow(
                color: Colors.black.withValues(alpha: 0.5),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
        ),
        textDirection: TextDirection.ltr,
        textAlign: TextAlign.center,
      );
      textPainter.layout();
      textPainter.paint(
        canvas,
        Offset(
          (size.width - textPainter.width) / 2,
          (size.height - textPainter.height) / 2 - 40,
        ),
      );

      final subTextPainter = TextPainter(
        text: TextSpan(
          text: 'Todos os elementos estão corretos!',
          style: TextStyle(
            fontSize: 20,
            color: Colors.white.withValues(alpha: textOpacity * 0.9),
          ),
        ),
        textDirection: TextDirection.ltr,
        textAlign: TextAlign.center,
      );
      subTextPainter.layout();
      subTextPainter.paint(
        canvas,
        Offset(
          (size.width - subTextPainter.width) / 2,
          (size.height - subTextPainter.height) / 2 + 20,
        ),
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
