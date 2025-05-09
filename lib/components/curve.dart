import 'package:flowerapp/constants.dart';
import 'package:flutter/material.dart';

class ImageClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    var path = Path();

    path.lineTo(0, size.height * 0.30);

    path.quadraticBezierTo(
      size.width * 0.25,
      size.height * 0.36,
      size.width * 0.70,
      size.height * 0.30,
    );
    path.lineTo(size.width, size.height * 0.25);

    path.lineTo(size.width, 0);
    path.lineTo(0, 0);

    path.close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

class CurvePainter extends CustomPainter {
  final BuildContext context;
  final bool isActive; // Paramètre optionnel pour différents états

  CurvePainter(this.context, {this.isActive = false});

  @override
  void paint(Canvas canvas, Size size) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    final paint = Paint()
      ..color = isActive 
          ? isDarkMode
              ? theme.colorScheme.primaryContainer
              : kSpiritedGreen.withOpacity(0.9)
          : isDarkMode
              ? theme.colorScheme.surfaceContainerLow
              : kSpiritedGreen.withOpacity(0.7)
      ..style = PaintingStyle.fill;

    final path = Path()
      ..moveTo(0, size.height * 0.70)
      ..quadraticBezierTo(
        size.width * 0.40,
        size.height * 0.80,
        size.width * 0.75,
        size.height * 0.60,
      )
      ..quadraticBezierTo(
        size.width * 0.95,
        size.height * 0.48,
        size.width,
        size.height * 0.32,
      )
      ..lineTo(size.width, 20)
      ..quadraticBezierTo(size.width, 0, size.width - 20, 0)
      ..lineTo(20, 0)
      ..quadraticBezierTo(0, 0, 0, 20)
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}