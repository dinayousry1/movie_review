import '../../../../core/utils/result.dart';
import '../entities/movie.dart';

abstract interface class MovieRepository {
  /// Populates the catalog with starter movies when it is empty.
  Future<Result<void>> seedCatalog();

  Future<Result<List<Movie>>> getTrendingMovies();

  Future<Result<List<Movie>>> getPopularMovies();

  Future<Result<List<Movie>>> getAllMovies();

  Stream<Movie> watchMovie(String id);
}
