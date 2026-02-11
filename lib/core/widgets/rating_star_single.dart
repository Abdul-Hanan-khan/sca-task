import 'package:flutter/material.dart';
class StarRating extends StatelessWidget {
  final double currentValue;
  final double maxValue;
  final double size;

  const StarRating({
    super.key,
    required this.currentValue,
    required this.maxValue,
    this.size = 24,
  });

  @override
  Widget build(BuildContext context) {
    final percentage = (currentValue / maxValue).clamp(0.0, 1.0);
    return Stack(
      children: [
        Icon(Icons.star, size: size, color: Colors.grey[300]),
        ClipRect(
          clipper: _StarClipper(percentage),
          child: Icon(Icons.star, size: size, color: Colors.orange),
        ),
      ],
    );
  }
}

class _StarClipper extends CustomClipper<Rect> {
  final double fillPercent;
  _StarClipper(this.fillPercent);

  @override
  Rect getClip(Size size) {
    return Rect.fromLTRB(0, 0, size.width * fillPercent, size.height);
  }

  @override
  bool shouldReclip(_StarClipper oldClipper) {
    return oldClipper.fillPercent != fillPercent;
  }
}