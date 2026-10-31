import '../../../../core/utils/result.dart';
import '../../domain/entities/movie.dart';
import '../../domain/repositories/movie_repository.dart';
import '../datasources/movie_remote_data_source.dart';

class MovieRepositoryImpl implements MovieRepository {
  const MovieRepositoryImpl(this._remote);

  final MovieRemoteDataSource _remote;

  @override
  Future<Result<void>> seedCatalog() => guard(_remote.seedIfEmpty);

  @override
  Future<Result<List<Movie>>> getTrendingMovies() => guard(_remote.getTrending);

  @override
  Future<Result<List<Movie>>> getPopularMovies() => guard(_remote.getPopular);

  @override
  Future<Result<List<Movie>>> getAllMovies() => guard(_remote.getAll);

  @override
  Stream<Movie> watchMovie(String id) => guardStream(_remote.watchMovie(id));
}
