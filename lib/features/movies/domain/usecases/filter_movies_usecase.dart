import '../entities/movie.dart';
import '../entities/movie_filter.dart';

/// Searches by title or cast name, narrows by genre and sorts the result.
class FilterMoviesUseCase {
  const FilterMoviesUseCase();

  List<Movie> call(List<Movie> movies, MovieFilter filter) {
    final query = filter.query.trim().toLowerCase();

    final results = movies.where((movie) {
      final matchesGenre = filter.genre == null || movie.genres.contains(filter.genre);
      final matchesQuery = query.isEmpty ||
          movie.title.toLowerCase().contains(query) ||
          movie.cast.any((member) => member.name.toLowerCase().contains(query));
      return matchesGenre && matchesQuery;
    }).toList();

    results.sort(switch (filter.sort) {
      MovieSort.popularity => (a, b) => b.popularity.compareTo(a.popularity),
      MovieSort.rating => (a, b) => b.rating.compareTo(a.rating),
      MovieSort.newest => (a, b) => b.releaseYear.compareTo(a.releaseYear),
      MovieSort.title => (a, b) => a.title.compareTo(b.title),
    });
    return results;
  }
}
