import 'package:equatable/equatable.dart';

class Review extends Equatable {
  const Review({
    required this.id,
    required this.movieId,
    required this.movieTitle,
    required this.moviePosterUrl,
    required this.userId,
    required this.userName,
    required this.rating,
    required this.content,
    required this.createdAt,
    this.updatedAt,
  });

  /// Each user can review a movie once, so the id is derived from both.
  static String buildId({required String movieId, required String userId}) => '${movieId}_$userId';

  final String id;
  final String movieId;
  final String movieTitle;
  final String moviePosterUrl;
  final String userId;
  final String userName;

  /// 1–5 stars.
  final int rating;
  final String content;
  final DateTime createdAt;
  final DateTime? updatedAt;

  bool get isEdited => updatedAt != null;

  @override
  List<Object?> get props => [
        id,
        movieId,
        movieTitle,
        moviePosterUrl,
        userId,
        userName,
        rating,
        content,
        createdAt,
        updatedAt,
      ];
}
