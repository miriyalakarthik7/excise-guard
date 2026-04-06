import 'package:flutter/material.dart';

class AppLogo extends StatelessWidget {
  final double size;

  const AppLogo({super.key, this.size = 100});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: LogoPainter(),
      ),
    );
  }
}

class LogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // Draw Shield (Black Outline)
    final shieldPaint = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.08
      ..strokeJoin = StrokeJoin.round;

    final path = Path();
    path.moveTo(size.width * 0.1, size.width * 0.2);
    path.lineTo(size.width * 0.5, size.width * 0.05);
    path.lineTo(size.width * 0.9, size.width * 0.2);
    path.lineTo(size.width * 0.9, size.width * 0.5);
    path.quadraticBezierTo(
        size.width * 0.9, size.width * 0.82, size.width * 0.5, size.width * 0.95);
    path.quadraticBezierTo(
        size.width * 0.1, size.width * 0.82, size.width * 0.1, size.width * 0.5);
    path.close();

    canvas.drawPath(path, shieldPaint);

    // Draw Bottle (Green) inside
    final bottlePaint = Paint()
      ..color = const Color(0xFF0F9D28) 
      ..style = PaintingStyle.fill;

    // Drawing bottle body
    final bottlePath = Path();
    // neck top
    bottlePath.moveTo(size.width * 0.45, size.width * 0.4);
    bottlePath.lineTo(size.width * 0.55, size.width * 0.4);
    // neck to body
    bottlePath.lineTo(size.width * 0.55, size.width * 0.48);
    bottlePath.quadraticBezierTo(
        size.width * 0.62, size.width * 0.5, size.width * 0.62, size.width * 0.55);
    // body bottom
    bottlePath.lineTo(size.width * 0.62, size.width * 0.72);
    bottlePath.lineTo(size.width * 0.38, size.width * 0.72);
    bottlePath.lineTo(size.width * 0.38, size.width * 0.55);
    // body back to neck
    bottlePath.quadraticBezierTo(
        size.width * 0.38, size.width * 0.5, size.width * 0.45, size.width * 0.48);
    bottlePath.close();

    canvas.drawPath(bottlePath, bottlePaint);

    // White label inside bottle
    final labelPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;
    
    canvas.drawRRect(
      RRect.fromRectAndRadius(
          Rect.fromCenter(
              center: Offset(size.width * 0.5, size.width * 0.62),
              width: size.width * 0.12,
              height: size.width * 0.1),
          const Radius.circular(2)),
      labelPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
