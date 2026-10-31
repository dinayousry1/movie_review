import '../../../../core/error/failures.dart';
import '../../../../core/utils/result.dart';
import '../../../auth/domain/repositories/auth_repository.dart';
import '../entities/review.dart';
import '../repositories/review_repository.dart';

class SubmitReviewParams {
  const SubmitReviewParams({
    required this.movieId,
    required this.movieTitle,
    required this.moviePosterUrl,
    required this.rating,
    required this.content,
  });

  final String movieId;
  final String movieTitle;
  final String moviePosterUrl;
  final int rating;
  final String content;
}

class SubmitReviewUseCase {
  const SubmitReviewUseCase(this._reviews, this._auth);

  static const minContentLength = 10;
  static const maxContentLength = 500;

  final ReviewRepository _reviews;
  final AuthRepository _auth;

  Future<Result<void>> call(SubmitReviewParams params) async {
    final user = _auth.currentUser;
    if (user == null) return const Err(AuthFailure('Please sign in to write a review.'));

    final content = params.content.trim();
    if (params.rating < 1 || params.rating > 5) {
      return const Err(ValidationFailure('Please select a rating from 1 to 5 stars.'));
    }
    if (content.length < minContentLength) {
      return const Err(
        ValidationFailure('Your review should be at least $minContentLength characters.'),
      );
    }
    if (content.length > maxContentLength) {
      return const Err(
        ValidationFailure('Your review cannot exceed $maxContentLength characters.'),
      );
    }

    return _reviews.submitReview(
      Review(
        id: Review.buildId(movieId: params.movieId, userId: user.id),
        movieId: params.movieId,
        movieTitle: params.movieTitle,
        moviePosterUrl: params.moviePosterUrl,
        userId: user.id,
        userName: user.name,
        rating: params.rating,
        content: content,
        createdAt: DateTime.now(),
      ),
    );
  }
}
