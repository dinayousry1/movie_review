import '../../../../core/utils/result.dart';
import '../entities/movie.dart';
import '../repositories/movie_repository.dart';

class GetAllMoviesUseCase {
  const GetAllMoviesUseCase(this._repository);

  final MovieRepository _repository;

  Future<Result<List<Movie>>> call() => _repository.getAllMovies();
}
