import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/star_rating.dart';
import '../../domain/entities/movie.dart';

/// Critics score next to the community average.
class RatingOverview extends StatelessWidget {
  const RatingOverview({super.key, required this.movie});

  final Movie movie;

  @override
  Widget build(BuildContext context) {
    final reviews = movie.reviewsCount;

    return Row(
      children: [
        Expanded(
          child: _RatingCard(
            label: 'Critics score',
            value: Formatters.rating(movie.rating),
            suffix: '/10',
            footer: const Icon(Icons.star_rounded, color: AppColors.primary, size: 20),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _RatingCard(
            label: '$reviews ${reviews == 1 ? 'review' : 'reviews'}',
            value: reviews == 0 ? '–' : Formatters.rating(movie.userRating),
            suffix: '/5',
            footer: StarRating(value: movie.userRating),
          ),
        ),
      ],
    );
  }
}

class _RatingCard extends StatelessWidget {
  const _RatingCard({
    required this.label,
    required this.value,
    required this.suffix,
    required this.footer,
  });

  final String label;
  final String value;
  final String suffix;
  final Widget footer;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: value,
                  style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w800),
                ),
                TextSpan(
                  text: ' $suffix',
                  style: const TextStyle(color: AppColors.textSecondary, fontSize: 14),
                ),
              ],
            ),
          ),
          const SizedBox(height: 6),
          footer,
          const SizedBox(height: 6),
          Text(label, style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
        ],
      ),
    );
  }
}
