import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/entities/review.dart';

class ReviewModel extends Review {
  const ReviewModel({
    required super.id,
    required super.movieId,
    required super.movieTitle,
    required super.moviePosterUrl,
    required super.userId,
    required super.userName,
    required super.rating,
    required super.content,
    required super.createdAt,
    super.updatedAt,
  });

  factory ReviewModel.fromEntity(Review review) {
    return ReviewModel(
      id: review.id,
      movieId: review.movieId,
      movieTitle: review.movieTitle,
      moviePosterUrl: review.moviePosterUrl,
      userId: review.userId,
      userName: review.userName,
      rating: review.rating,
      content: review.content,
      createdAt: review.createdAt,
      updatedAt: review.updatedAt,
    );
  }

  factory ReviewModel.fromMap(String id, Map<String, dynamic> map) {
    return ReviewModel(
      id: id,
      movieId: map['movieId'] as String? ?? '',
      movieTitle: map['movieTitle'] as String? ?? '',
      moviePosterUrl: map['moviePosterUrl'] as String? ?? '',
      userId: map['userId'] as String? ?? '',
      userName: map['userName'] as String? ?? 'Anonymous',
      rating: (map['rating'] as num?)?.toInt() ?? 0,
      content: map['content'] as String? ?? '',
      // Server timestamps are null until the write is confirmed.
      createdAt: (map['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      updatedAt: (map['updatedAt'] as Timestamp?)?.toDate(),
    );
  }

  /// Fields that may change when the author edits the review.
  Map<String, dynamic> toEditableMap() => {
        'movieTitle': movieTitle,
        'moviePosterUrl': moviePosterUrl,
        'userName': userName,
        'rating': rating,
        'content': content,
      };

  Map<String, dynamic> toCreateMap() => {
        ...toEditableMap(),
        'movieId': movieId,
        'userId': userId,
        'createdAt': FieldValue.serverTimestamp(),
      };
}
