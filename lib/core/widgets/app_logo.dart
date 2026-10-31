import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class AppLogo extends StatelessWidget {
  const AppLogo({super.key, this.size = 96});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        gradient: AppColors.primaryGradient,
        borderRadius: BorderRadius.circular(size * 0.28),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.3),
            blurRadius: size * 0.4,
            offset: Offset(0, size * 0.1),
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Icon(Icons.movie_creation_rounded, size: size * 0.55, color: AppColors.card),
          Positioned(
            right: size * 0.12,
            bottom: size * 0.12,
            child: Container(
              padding: EdgeInsets.all(size * 0.03),
              decoration: BoxDecoration(
                color: AppColors.ratingGold,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.card, width: size * 0.02),
              ),
              child: Icon(Icons.star_rounded, size: size * 0.18, color: AppColors.card),
            ),
          ),
        ],
      ),
    );
  }
}
