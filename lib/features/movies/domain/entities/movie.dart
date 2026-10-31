import 'package:equatable/equatable.dart';

import 'cast_member.dart';

class Movie extends Equatable {
  const Movie({
    required this.id,
    required this.title,
    required this.overview,
    required this.posterUrl,
    required this.genres,
    required this.releaseYear,
    required this.durationMinutes,
    required this.rating,
    required this.popularity,
    this.backdropUrl = '',
    this.isTrending = false,
    this.cast = const [],
    this.reviewsCount = 0,
    this.userRatingSum = 0,
  });

  final String id;
  final String title;
  final String overview;
  final String posterUrl;
  final String backdropUrl;
  final List<String> genres;
  final int releaseYear;
  final int durationMinutes;

  /// Critics rating on a 0–10 scale.
  final double rating;
  final double popularity;
  final bool isTrending;
  final List<CastMember> cast;

  /// Aggregates maintained when users write or delete reviews.
  final int reviewsCount;
  final double userRatingSum;

  /// Average community rating on a 0–5 scale.
  double get userRating => reviewsCount == 0 ? 0 : userRatingSum / reviewsCount;

  String get headerImageUrl => backdropUrl.isNotEmpty ? backdropUrl : posterUrl;

  @override
  List<Object?> get props => [
        id,
        title,
        overview,
        posterUrl,
        backdropUrl,
        genres,
        releaseYear,
        durationMinutes,
        rating,
        popularity,
        isTrending,
        cast,
        reviewsCount,
        userRatingSum,
      ];
}
