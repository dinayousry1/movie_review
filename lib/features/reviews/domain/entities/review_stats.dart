import 'package:equatable/equatable.dart';

import 'review.dart';

class ReviewStats extends Equatable {
  const ReviewStats({required this.average, required this.total, required this.distribution});

  factory ReviewStats.fromReviews(List<Review> reviews) {
    final distribution = {for (var stars = 1; stars <= 5; stars++) stars: 0};
    var sum = 0;
    for (final review in reviews) {
      distribution.update(review.rating, (count) => count + 1, ifAbsent: () => 1);
      sum += review.rating;
    }
    return ReviewStats(
      average: reviews.isEmpty ? 0 : sum / reviews.length,
      total: reviews.length,
      distribution: distribution,
    );
  }

  static const empty = ReviewStats(average: 0, total: 0, distribution: {});

  final double average;
  final int total;

  /// Number of reviews per star value (1–5).
  final Map<int, int> distribution;

  double shareOf(int stars) => total == 0 ? 0 : (distribution[stars] ?? 0) / total;

  @override
  List<Object?> get props => [average, total, distribution];
}
