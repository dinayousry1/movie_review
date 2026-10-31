import '../../../../core/utils/result.dart';
import '../entities/movie.dart';
import '../repositories/movie_repository.dart';

class GetPopularMoviesUseCase {
  const GetPopularMoviesUseCase(this._repository);

  final MovieRepository _repository;

  Future<Result<List<Movie>>> call() => _repository.getPopularMovies();
}
