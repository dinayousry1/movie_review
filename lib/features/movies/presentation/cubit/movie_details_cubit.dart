import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/result.dart';
import '../../domain/entities/movie.dart';
import '../../domain/usecases/watch_movie_usecase.dart';

enum MovieDetailsStatus { loading, success, failure }

class MovieDetailsState extends Equatable {
  const MovieDetailsState({this.status = MovieDetailsStatus.loading, this.movie, this.message});

  final MovieDetailsStatus status;
  final Movie? movie;
  final String? message;

  @override
  List<Object?> get props => [status, movie, message];
}

/// Streams a single movie so rating aggregates update live after a review.
class MovieDetailsCubit extends Cubit<MovieDetailsState> {
  MovieDetailsCubit(this._watchMovie) : super(const MovieDetailsState());

  final WatchMovieUseCase _watchMovie;
  StreamSubscription<Movie>? _subscription;

  void load(String movieId) {
    _subscription?.cancel();
    emit(const MovieDetailsState());
    _subscription = _watchMovie(movieId).listen(
      (movie) => emit(MovieDetailsState(status: MovieDetailsStatus.success, movie: movie)),
      onError: (Object error) => emit(MovieDetailsState(
        status: MovieDetailsStatus.failure,
        movie: state.movie,
        message: errorMessageOf(error),
      )),
    );
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
