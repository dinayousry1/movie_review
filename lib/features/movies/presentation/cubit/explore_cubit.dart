import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/result.dart';
import '../../domain/entities/movie.dart';
import '../../domain/entities/movie_filter.dart';
import '../../domain/usecases/extract_genres_usecase.dart';
import '../../domain/usecases/filter_movies_usecase.dart';
import '../../domain/usecases/get_all_movies_usecase.dart';

enum ExploreStatus { loading, success, failure }

class ExploreState extends Equatable {
  const ExploreState({
    this.status = ExploreStatus.loading,
    this.catalog = const [],
    this.results = const [],
    this.genres = const [],
    this.filter = const MovieFilter(),
    this.message,
  });

  final ExploreStatus status;
  final List<Movie> catalog;
  final List<Movie> results;
  final List<String> genres;
  final MovieFilter filter;
  final String? message;

  ExploreState copyWith({
    ExploreStatus? status,
    List<Movie>? catalog,
    List<Movie>? results,
    List<String>? genres,
    MovieFilter? filter,
    String? message,
  }) {
    return ExploreState(
      status: status ?? this.status,
      catalog: catalog ?? this.catalog,
      results: results ?? this.results,
      genres: genres ?? this.genres,
      filter: filter ?? this.filter,
      message: message,
    );
  }

  @override
  List<Object?> get props => [status, catalog, results, genres, filter, message];
}

class ExploreCubit extends Cubit<ExploreState> {
  ExploreCubit(this._getAllMovies, this._filterMovies, this._extractGenres)
      : super(const ExploreState());

  static const _debounceDuration = Duration(milliseconds: 300);

  final GetAllMoviesUseCase _getAllMovies;
  final FilterMoviesUseCase _filterMovies;
  final ExtractGenresUseCase _extractGenres;

  Timer? _debounce;

  Future<void> load() async {
    if (state.catalog.isEmpty) emit(state.copyWith(status: ExploreStatus.loading));

    final result = await _getAllMovies();
    switch (result) {
      case Ok(data: final movies):
        emit(state.copyWith(
          status: ExploreStatus.success,
          catalog: movies,
          genres: _extractGenres(movies),
          results: _filterMovies(movies, state.filter),
        ));
      case Err(:final failure):
        emit(state.copyWith(status: ExploreStatus.failure, message: failure.message));
    }
  }

  void search(String query) {
    _debounce?.cancel();
    _debounce = Timer(_debounceDuration, () => _apply(state.filter.copyWith(query: query)));
  }

  void selectGenre(String? genre) => _apply(state.filter.copyWith(genre: () => genre));

  void changeSort(MovieSort sort) => _apply(state.filter.copyWith(sort: sort));

  void _apply(MovieFilter filter) {
    if (isClosed) return;
    emit(state.copyWith(filter: filter, results: _filterMovies(state.catalog, filter)));
  }

  @override
  Future<void> close() {
    _debounce?.cancel();
    return super.close();
  }
}
