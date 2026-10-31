import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/result.dart';
import '../../domain/entities/movie.dart';
import '../../domain/usecases/get_popular_movies_usecase.dart';
import '../../domain/usecases/get_trending_movies_usecase.dart';
import '../../domain/usecases/seed_catalog_usecase.dart';

enum HomeStatus { loading, success, failure }

class HomeState extends Equatable {
  const HomeState({
    this.status = HomeStatus.loading,
    this.trending = const [],
    this.popular = const [],
    this.message,
  });

  final HomeStatus status;
  final List<Movie> trending;
  final List<Movie> popular;
  final String? message;

  HomeState copyWith({
    HomeStatus? status,
    List<Movie>? trending,
    List<Movie>? popular,
    String? message,
  }) {
    return HomeState(
      status: status ?? this.status,
      trending: trending ?? this.trending,
      popular: popular ?? this.popular,
      message: message,
    );
  }

  @override
  List<Object?> get props => [status, trending, popular, message];
}

class HomeCubit extends Cubit<HomeState> {
  HomeCubit(this._seedCatalog, this._getTrending, this._getPopular) : super(const HomeState());

  final SeedCatalogUseCase _seedCatalog;
  final GetTrendingMoviesUseCase _getTrending;
  final GetPopularMoviesUseCase _getPopular;

  bool _seeded = false;

  Future<void> load({bool showLoading = true}) async {
    if (showLoading) emit(state.copyWith(status: HomeStatus.loading));

    if (!_seeded) {
      final seed = await _seedCatalog();
      if (seed case Err(:final failure)) {
        emit(state.copyWith(status: HomeStatus.failure, message: failure.message));
        return;
      }
      _seeded = true;
    }

    final (trending, popular) = await (_getTrending(), _getPopular()).wait;
    switch ((trending, popular)) {
      case (Ok(data: final trendingMovies), Ok(data: final popularMovies)):
        emit(HomeState(
          status: HomeStatus.success,
          trending: trendingMovies,
          popular: popularMovies,
        ));
      case (Err(:final failure), _) || (_, Err(:final failure)):
        emit(state.copyWith(status: HomeStatus.failure, message: failure.message));
    }
  }

  Future<void> refresh() => load(showLoading: false);
}
