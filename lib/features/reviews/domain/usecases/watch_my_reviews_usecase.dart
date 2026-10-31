import '../../../auth/domain/repositories/auth_repository.dart';
import '../entities/review.dart';
import '../repositories/review_repository.dart';

/// Streams the reviews written by the signed-in user.
class WatchMyReviewsUseCase {
  const WatchMyReviewsUseCase(this._reviews, this._auth);

  final ReviewRepository _reviews;
  final AuthRepository _auth;

  Stream<List<Review>> call() {
    final user = _auth.currentUser;
    if (user == null) return Stream.value(const []);
    return _reviews.watchUserReviews(user.id);
  }
}
