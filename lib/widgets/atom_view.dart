import 'dart:math';

import 'package:flutter/material.dart';

import '../models/chemical_element.dart';

/// Distribuição simplificada de elétrons por camada (modelo de Bohr),
/// suficiente para visualização educativa.
List<int> electronShells(int atomicNumber) {
  const capacities = [2, 8, 18, 32, 32, 18, 8];
  final shells = <int>[];
  var remaining = atomicNumber;
  for (final capacity in capacities) {
    if (remaining <= 0) break;
    final inShell = min(remaining, capacity);
    shells.add(inShell);
    remaining -= inShell;
  }
  return shells;
}

/// Átomo animado em 2D com profundidade (gradientes e sombras): núcleo
/// com o símbolo e elétrons girando nas camadas. É a figura animada do
/// elemento na tela de consulta — sem precisar de motor 3D pesado.
class AtomView extends StatefulWidget {
  final ChemicalElement element;
  final double size;

  const AtomView({super.key, required this.element, this.size = 220});

  @override
  State<AtomView> createState() => _AtomViewState();
}

class _AtomViewState extends State<AtomView>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 12),
    )..repeat();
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
      builder: (context, _) {
        return CustomPaint(
          size: Size.square(widget.size),
          painter: _AtomPainter(
            element: widget.element,
            rotation: _controller.value * 2 * pi,
          ),
        );
      },
    );
  }
}

class _AtomPainter extends CustomPainter {
  final ChemicalElement element;
  final double rotation;

  _AtomPainter({required this.element, required this.rotation});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final shells = electronShells(element.atomicNumber);
    final maxRadius = size.width / 2 - 10;
    final nucleusRadius = size.width * 0.16;

    // Camadas e elétrons.
    for (var i = 0; i < shells.length; i++) {
      final radius = shells.length == 1
          ? maxRadius * 0.75
          : nucleusRadius +
              (maxRadius - nucleusRadius) * (i + 1) / shells.length;
      final orbitPaint = Paint()
        ..color = Colors.white.withValues(alpha: 0.18)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1;
      canvas.drawCircle(center, radius, orbitPaint);

      final electrons = shells[i];
      // Camadas internas giram mais rápido, como num átomo de verdade
      // (em escala ilustrativa).
      final speed = 1.0 + (shells.length - i) * 0.35;
      for (var j = 0; j < electrons; j++) {
        final angle = rotation * speed + (2 * pi * j / electrons);
        final pos =
            center + Offset(cos(angle) * radius, sin(angle) * radius * 0.96);
        final electronPaint = Paint()
          ..shader = RadialGradient(
            colors: [Colors.white, element.color],
          ).createShader(Rect.fromCircle(center: pos, radius: 5));
        canvas.drawCircle(pos, 4.2, electronPaint);
      }
    }

    // Núcleo com gradiente (efeito de esfera).
    final nucleusPaint = Paint()
      ..shader = RadialGradient(
        center: const Alignment(-0.4, -0.4),
        colors: [
          Colors.white.withValues(alpha: 0.95),
          element.color,
          element.color.withValues(alpha: 0.55),
        ],
        stops: const [0.0, 0.45, 1.0],
      ).createShader(Rect.fromCircle(center: center, radius: nucleusRadius));
    canvas.drawCircle(center, nucleusRadius, nucleusPaint);

    final textPainter = TextPainter(
      text: TextSpan(
        text: element.symbol,
        style: TextStyle(
          color: Colors.white,
          fontSize: nucleusRadius * 0.95,
          fontWeight: FontWeight.bold,
          shadows: const [Shadow(color: Colors.black54, blurRadius: 4)],
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    textPainter.paint(
      canvas,
      center - Offset(textPainter.width / 2, textPainter.height / 2),
    );
  }

  @override
  bool shouldRepaint(_AtomPainter oldDelegate) =>
      oldDelegate.rotation != rotation || oldDelegate.element != element;
}
