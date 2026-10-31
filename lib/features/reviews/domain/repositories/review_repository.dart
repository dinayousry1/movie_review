import '../../../../core/utils/result.dart';
import '../entities/review.dart';

abstract interface class ReviewRepository {
  Stream<List<Review>> watchMovieReviews(String movieId);

  Stream<List<Review>> watchUserReviews(String userId);

  Future<Result<Review?>> getReview(String reviewId);

  /// Creates the review, or updates it if the user already reviewed the movie.
  Future<Result<void>> submitReview(Review review);

  Future<Result<void>> deleteReview(String reviewId);
}
