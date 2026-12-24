import 'package:flutter/material.dart';

/// Başlıklarda / arka planlarda kullanılan yumuşak dekoratif desen.
class DecorativePattern extends StatelessWidget {
  final double opacity;

  const DecorativePattern({super.key, this.opacity = 0.10});

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: CustomPaint(
        painter: _PatternPainter(opacity),
        size: Size.infinite,
      ),
    );
  }
}

class _PatternPainter extends CustomPainter {
  final double opacity;

  _PatternPainter(this.opacity);

  @override
  void paint(Canvas canvas, Size size) {
    final stroke = Paint()
      ..color = Colors.white.withOpacity(opacity)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4;
    final fill = Paint()..color = Colors.white.withOpacity(opacity * 0.55);

    canvas.drawCircle(
      Offset(size.width * 0.94, size.height * 0.08),
      size.width * 0.26,
      stroke,
    );
    canvas.drawCircle(
      Offset(size.width * 0.80, size.height * 0.90),
      size.width * 0.18,
      fill,
    );
    canvas.drawCircle(
      Offset(size.width * 0.03, size.height * 0.95),
      size.width * 0.14,
      stroke,
    );

    for (var i = 0; i < 5; i++) {
      canvas.drawCircle(
        Offset(
          size.width * 0.10 + i * 16,
          size.height * 0.14 + (i.isEven ? 0 : 12),
        ),
        2.2,
        fill,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _PatternPainter oldDelegate) =>
      oldDelegate.opacity != opacity;
}