import 'package:flutter/material.dart';

class ZigZagUnderlinePainter extends CustomPainter {

  final Color color;
  final double amplitude;
  final int breakingPoints;
  final double strokeWidth;

  const new({
    required this.color,
    this.amplitude = 1.3,
    this.breakingPoints = 4,
    this.strokeWidth = 2,
  });


  @override
  void paint(Canvas canvas, Size size) {
    
    final paint = Paint();

    paint.color = color;
    paint.style = PaintingStyle.stroke;
    paint.strokeWidth = strokeWidth;
    paint.strokeJoin = StrokeJoin.miter;
    paint.strokeCap = StrokeCap.round;

    final y = size.height - 1;

    final steps = breakingPoints * 2;
    final stepWidth = size.width / steps;
    final path = Path();
    path.moveTo(0.0, y);

    for (var i = 1; i <= steps; i++) {
      final x = (i == steps) ? size.width : i * stepWidth;
      path.lineTo(x, i.isOdd ? y - amplitude : y);
    }

    canvas.drawPath(path, paint);
  }


  @override
  bool shouldRepaint(ZigZagUnderlinePainter oldDelegate) {
    return 
      oldDelegate.color != color ||
      oldDelegate.amplitude != amplitude ||
      oldDelegate.breakingPoints != breakingPoints ||
      oldDelegate.strokeWidth != strokeWidth;
  }
}