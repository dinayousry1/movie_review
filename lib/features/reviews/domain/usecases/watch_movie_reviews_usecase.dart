import '../entities/review.dart';
import '../repositories/review_repository.dart';

class WatchMovieReviewsUseCase {
  const WatchMovieReviewsUseCase(this._repository);

  final ReviewRepository _repository;

  Stream<List<Review>> call(String movieId) => _repository.watchMovieReviews(movieId);
}
