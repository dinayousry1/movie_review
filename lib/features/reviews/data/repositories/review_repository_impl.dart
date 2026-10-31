import '../../../../core/utils/result.dart';
import '../../domain/entities/review.dart';
import '../../domain/repositories/review_repository.dart';
import '../datasources/review_remote_data_source.dart';
import '../models/review_model.dart';

class ReviewRepositoryImpl implements ReviewRepository {
  const ReviewRepositoryImpl(this._remote);

  final ReviewRemoteDataSource _remote;

  @override
  Stream<List<Review>> watchMovieReviews(String movieId) {
    return guardStream(_remote.watchMovieReviews(movieId));
  }

  @override
  Stream<List<Review>> watchUserReviews(String userId) {
    return guardStream(_remote.watchUserReviews(userId));
  }

  @override
  Future<Result<Review?>> getReview(String reviewId) => guard(() => _remote.getReview(reviewId));

  @override
  Future<Result<void>> submitReview(Review review) {
    return guard(() => _remote.submitReview(ReviewModel.fromEntity(review)));
  }

  @override
  Future<Result<void>> deleteReview(String reviewId) => guard(() => _remote.deleteReview(reviewId));
}
