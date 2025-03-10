import 'package:flutter/material.dart';
import 'dart:math';

class CustomCircularProgressIndicator extends StatelessWidget {
  final double radius;
  final double lineWidth;
  final double percent;
  final Color backgroundColor;
  final Color progressColor;

  const CustomCircularProgressIndicator({super.key,
    required this.radius,
    required this.lineWidth,
    required this.percent,
    required this.backgroundColor,
    required this.progressColor,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(radius * 2, radius * 2),
      painter: _CustomCircularProgressPainter(
        lineWidth: lineWidth,
        percent: percent,
        backgroundColor: backgroundColor,
        progressColor: progressColor,
      ),
    );
  }
}

class _CustomCircularProgressPainter extends CustomPainter {
  final double lineWidth;
  final double percent;
  final Color backgroundColor;
  final Color progressColor;

  _CustomCircularProgressPainter({
    required this.lineWidth,
    required this.percent,
    required this.backgroundColor,
    required this.progressColor,
  });


  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - lineWidth / 2;

    // Draw background circle
    final backgroundPaint = Paint()
      ..color = backgroundColor
      ..strokeWidth = lineWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.butt;

    canvas.drawCircle(center, radius, backgroundPaint);

    // Draw progress arc
    final sweepAngle = 2 * pi * percent;

    // Draw the main progress arc with a butt start
    final progressPaint = Paint()
      ..color = progressColor
      ..strokeWidth = lineWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.butt; // Start with butt cap

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -pi / 2, // Start from the top
      sweepAngle,
      false,
      progressPaint,
    );

    // Draw a small rounded cap at the end of the arc
    if (percent > 0) {
      final endAngle = -pi / 2 + sweepAngle;
      final endPaint = Paint()
        ..color = progressColor
        ..strokeWidth = lineWidth
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round; // Round cap for the end

      // Draw a small arc (1 degree) at the end to apply the rounded cap
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        endAngle - 0.017, // 1 degree in radians (to create a small arc)
        0.017, // 1 degree in radians
        false,
        endPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}