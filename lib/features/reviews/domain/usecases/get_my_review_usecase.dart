import '../../../../core/error/failures.dart';
import '../../../../core/utils/result.dart';
import '../../../auth/domain/repositories/auth_repository.dart';
import '../entities/review.dart';
import '../repositories/review_repository.dart';

/// Returns the signed-in user's review of a movie, or `null` if none exists.
class GetMyReviewUseCase {
  const GetMyReviewUseCase(this._reviews, this._auth);

  final ReviewRepository _reviews;
  final AuthRepository _auth;

  Future<Result<Review?>> call(String movieId) async {
    final user = _auth.currentUser;
    if (user == null) return const Err(AuthFailure('Please sign in to continue.'));
    return _reviews.getReview(Review.buildId(movieId: movieId, userId: user.id));
  }
}
