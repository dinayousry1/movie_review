import '../entities/movie.dart';

/// Returns the distinct genres of [movies], alphabetically.
class ExtractGenresUseCase {
  const ExtractGenresUseCase();

  List<String> call(List<Movie> movies) {
    return {for (final movie in movies) ...movie.genres}.toList()..sort();
  }
}
