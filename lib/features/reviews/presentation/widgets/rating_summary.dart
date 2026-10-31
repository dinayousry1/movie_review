import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/star_rating.dart';
import '../../domain/entities/review_stats.dart';

/// Average score plus a bar per star value.
class RatingSummary extends StatelessWidget {
  const RatingSummary({super.key, required this.stats});

  final ReviewStats stats;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Column(
            children: [
              Text(
                stats.total == 0 ? '–' : Formatters.rating(stats.average),
                style: const TextStyle(fontSize: 44, fontWeight: FontWeight.w800),
              ),
              StarRating(value: stats.average),
              const SizedBox(height: 6),
              Text(
                '${stats.total} ${stats.total == 1 ? 'review' : 'reviews'}',
                style: const TextStyle(color: AppColors.textSecondary, fontSize: 12),
              ),
            ],
          ),
          const SizedBox(width: 24),
          Expanded(
            child: Column(
              children: [
                for (var stars = 5; stars >= 1; stars--)
                  _DistributionBar(
                    stars: stars,
                    share: stats.shareOf(stars),
                    count: stats.distribution[stars] ?? 0,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DistributionBar extends StatelessWidget {
  const _DistributionBar({required this.stars, required this.share, required this.count});

  final int stars;
  final double share;
  final int count;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          SizedBox(
            width: 12,
            child: Text('$stars', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
          ),
          const Icon(Icons.star_rounded, size: 13, color: AppColors.primary),
          const SizedBox(width: 6),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: share,
                minHeight: 7,
                backgroundColor: AppColors.divider,
                color: AppColors.primary,
              ),
            ),
          ),
          SizedBox(
            width: 28,
            child: Text(
              '$count',
              textAlign: TextAlign.end,
              style: const TextStyle(color: AppColors.textSecondary, fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }
}
