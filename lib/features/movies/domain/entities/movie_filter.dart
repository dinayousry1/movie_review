import 'package:equatable/equatable.dart';

enum MovieSort {
  popularity('Most popular'),
  rating('Top rated'),
  newest('Newest'),
  title('A – Z');

  const MovieSort(this.label);

  final String label;
}

class MovieFilter extends Equatable {
  const MovieFilter({this.query = '', this.genre, this.sort = MovieSort.popularity});

  final String query;

  /// `null` means all genres.
  final String? genre;
  final MovieSort sort;

  MovieFilter copyWith({String? query, String? Function()? genre, MovieSort? sort}) {
    return MovieFilter(
      query: query ?? this.query,
      genre: genre != null ? genre() : this.genre,
      sort: sort ?? this.sort,
    );
  }

  @override
  List<Object?> get props => [query, genre, sort];
}
