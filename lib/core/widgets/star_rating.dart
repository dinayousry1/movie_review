import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// Read-only 5-star display supporting half stars.
class StarRating extends StatelessWidget {
  const StarRating({super.key, required this.value, this.size = 16});

  /// Value between 0 and 5.
  final double value;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (index) {
        final position = index + 1;
        final icon = value >= position
            ? Icons.star_rounded
            : value >= position - 0.5
                ? Icons.star_half_rounded
                : Icons.star_outline_rounded;
        return Icon(icon, size: size, color: AppColors.primary);
      }),
    );
  }
}

/// Tappable 1–5 star selector.
class StarRatingInput extends StatelessWidget {
  const StarRatingInput({
    super.key,
    required this.value,
    required this.onChanged,
    this.size = 44,
  });

  final int value;
  final ValueChanged<int> onChanged;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(5, (index) {
        final position = index + 1;
        final selected = position <= value;
        return IconButton(
          onPressed: () => onChanged(position),
          iconSize: size,
          tooltip: '$position star${position == 1 ? '' : 's'}',
          icon: AnimatedScale(
            scale: selected ? 1.1 : 1,
            duration: const Duration(milliseconds: 180),
            child: Icon(
              selected ? Icons.star_rounded : Icons.star_outline_rounded,
              color: selected ? AppColors.primary : AppColors.textSecondary,
            ),
          ),
        );
      }),
    );
  }
}
