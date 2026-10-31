import '../entities/movie.dart';
import '../repositories/movie_repository.dart';

class WatchMovieUseCase {
  const WatchMovieUseCase(this._repository);

  final MovieRepository _repository;

  Stream<Movie> call(String movieId) => _repository.watchMovie(movieId);
}
