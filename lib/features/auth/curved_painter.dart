import 'package:flutter/material.dart';

class CurvedPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()..color = Colors.white;

    // Define the points for the curve at the top
    final points = [
      const Offset(0, 0), // Starting point at the top-left corner
      Offset(0, size.height * 0.4),
      Offset(0.14, size.height * 0.4),
      Offset(104.61, size.height * 0.4),
      Offset(size.width * 0.5, size.height * 0.6),
      Offset(size.width, size.height * 0.4),
      Offset(size.width, 0), // Ending point at the top-right corner
    ];

    // Construct the path for the curve
    final Path path = Path()..moveTo(points[0].dx, points[0].dy);

    for (int i = 0; i < points.length - 1; i++) {
      final xc = (points[i].dx + points[i + 1].dx) / 2;
      final yc = (points[i].dy + points[i + 1].dy) / 2;

      path.quadraticBezierTo(points[i].dx, points[i].dy, xc, yc);
    }

    path..lineTo(size.width, size.height) // Straight line down the right side
    ..lineTo(0, size.height) // Straight line across the bottom
    ..close(); // Close the path

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}