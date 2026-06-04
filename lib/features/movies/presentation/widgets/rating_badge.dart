import 'package:flutter/material.dart';

class RatingBadge extends StatelessWidget {
  final double rating;
  final double size;

  const RatingBadge({super.key, required this.rating, this.size = 36});

  @override
  Widget build(BuildContext context) {
    if (rating == 0) return const SizedBox.shrink();

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.black.withOpacity(0.85),
            Colors.black.withOpacity(0.7),
          ],
        ),
        shape: BoxShape.circle,
        border: Border.all(color: _getRatingColor(rating), width: 2.5),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.star, color: _getRatingColor(rating), size: size * 0.25),
            const SizedBox(height: 2),
            Text(
              rating.toStringAsFixed(1),
              style: TextStyle(
                color: _getRatingColor(rating),
                fontSize: size * 0.35,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _getRatingColor(double rating) {
    if (rating >= 8.0) return const Color(0xFF4CAF50);
    if (rating >= 6.0) return const Color(0xFFFFA726);
    if (rating >= 4.0) return const Color(0xFFFF6B6B);
    return const Color(0xFFEF5350);
  }
}
