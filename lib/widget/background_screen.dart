import 'package:flutter/material.dart';

class ExactSplashBackgroundPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // ---------- BASE BACKGROUND
    final basePaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Colors.white, Colors.white],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), basePaint);

    // ---------- TOP WHITE RECTANGLE
    final rectHeight = size.height * 0.6;
    final rectPaint = Paint()..color = Colors.white;

    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, rectHeight), rectPaint);

    // ---------- CIRCLE 1 (CENTER / LOWER)
    final circle1Rect = Rect.fromCircle(
      center: Offset(size.width * 0.5, size.height * 0.8),
      radius: size.width * 0.55,
    );

    final circle1Paint = Paint()
      ..shader = const RadialGradient(
        colors: [Color(0xFFEFE3FF), Colors.white],
        stops: [0.6, 1.0],
      ).createShader(circle1Rect);

    canvas.drawCircle(circle1Rect.center, circle1Rect.width / 2, circle1Paint);

    // ---------- CIRCLE 2 (LEFT / MID)
    final circle2Rect = Rect.fromCircle(
      center: Offset(size.width * 0.5, size.height * 0.6),
      radius: size.width * 0.55,
    );

    final circle2Paint = Paint()
      ..shader = const RadialGradient(
        colors: [Color(0xFFD8B4FE), Colors.white54],
        stops: [0.2, 1.0],
      ).createShader(circle2Rect);

    canvas.drawCircle(circle2Rect.center, circle2Rect.width / 2, circle2Paint);

    // ---------- CIRCLE 3 (RIGHT / MID)
    final circle3Rect = Rect.fromCircle(
      center: Offset(size.width * 1.0, size.height * 0.6),
      radius: size.width * 0.75,
    );

    final circle3Paint = Paint()
      ..shader = const RadialGradient(
        colors: [Color(0xFFD8B4FE), Colors.white54],
        stops: [0.2, 1.0],
      ).createShader(circle3Rect);

    canvas.drawCircle(circle3Rect.center, circle3Rect.width / 2, circle3Paint);

    // ---------- CIRCLE 4 (RIGHT / MID)
    final circle4Rect = Rect.fromCircle(
      center: Offset(size.width * 0.1, size.height * 0.5),
      radius: size.width * 0.03,
    );

    final circle4Paint = Paint()
      ..shader = const RadialGradient(
        colors: [Color(0xFFD8B4FE), Colors.white54],
        stops: [0.2, 1.0],
      ).createShader(circle3Rect);

    canvas.drawCircle(circle4Rect.center, circle3Rect.width / 3, circle4Paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class CurvedGradientPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          const Color(0xFFE9D8FF),
          const Color(0xFFD6BCFA),
          const Color(0xFFB794F4),
          const Color(0xFF805AD5),
        ],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    final path = Path();

    path.moveTo(0, size.height * 0.55);

    path.quadraticBezierTo(
      size.width * 0.25,
      size.height * 0.35,
      size.width * 0.5,
      size.height * 0.45,
    );

    path.quadraticBezierTo(
      size.width * 0.8,
      size.height * 0.65,
      size.width,
      size.height * 0.25,
    );

    path.lineTo(size.width, 0);
    path.lineTo(0, 0);
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class OverlappingCirclesPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // BIG circle (back)
    _drawCircle(
      canvas,
      center: Offset(size.width * 1, size.height * -0.3),
      radius: size.width * 0.45,
      colors: [
        const Color.fromARGB(255, 255, 255, 255).withOpacity(.3),
        const Color.fromARGB(0, 255, 255, 255),
      ],
    );

    // MEDIUM circle (middle)
    _drawCircle(
      canvas,
      center: Offset(size.width * 1.1, size.height * 0.1),
      radius: size.width * 0.35,
      colors: [
        const Color.fromARGB(255, 255, 255, 255).withOpacity(.3),
        const Color.fromARGB(0, 255, 255, 255),
      ],
    );

    // SMALL circle (front)
    _drawCircle(
      canvas,
      center: Offset(size.width * 1.1, size.height * 0.25),
      radius: size.width * 0.25,
      colors: [
        const Color.fromARGB(255, 255, 255, 255).withOpacity(.3),
        const Color.fromARGB(0, 255, 255, 255),
      ],
    );
  }

  void _drawCircle(
    Canvas canvas, {
    required Offset center,
    required double radius,
    required List<Color> colors,
  }) {
    final paint = Paint()
      ..shader = RadialGradient(
        colors: colors,
        center: Alignment.topLeft,
        radius: 1.2,
      ).createShader(Rect.fromCircle(center: center, radius: radius));

    canvas.drawCircle(center, radius, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
