import 'package:equatable/equatable.dart';

/// A lightweight snapshot of a movie saved for later.
class WatchlistItem extends Equatable {
  const WatchlistItem({
    required this.movieId,
    required this.title,
    required this.posterUrl,
    required this.rating,
    required this.releaseYear,
    required this.genres,
    required this.addedAt,
  });

  final String movieId;
  final String title;
  final String posterUrl;
  final double rating;
  final int releaseYear;
  final List<String> genres;
  final DateTime addedAt;

  @override
  List<Object?> get props => [movieId, title, posterUrl, rating, releaseYear, genres, addedAt];
}
