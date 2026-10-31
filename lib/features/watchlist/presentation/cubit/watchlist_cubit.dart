import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/result.dart';
import '../../domain/entities/watchlist_item.dart';
import '../../domain/usecases/add_to_watchlist_usecase.dart';
import '../../domain/usecases/remove_from_watchlist_usecase.dart';
import '../../domain/usecases/watch_watchlist_usecase.dart';

enum WatchlistStatus { idle, loading, success, failure }

class WatchlistState extends Equatable {
  const WatchlistState({this.status = WatchlistStatus.idle, this.items = const [], this.message});

  final WatchlistStatus status;
  final List<WatchlistItem> items;
  final String? message;

  bool contains(String movieId) => items.any((item) => item.movieId == movieId);

  @override
  List<Object?> get props => [status, items, message];
}

/// App-wide watchlist, started on sign-in and cleared on sign-out.
class WatchlistCubit extends Cubit<WatchlistState> {
  WatchlistCubit(this._watchWatchlist, this._add, this._remove) : super(const WatchlistState());

  final WatchWatchlistUseCase _watchWatchlist;
  final AddToWatchlistUseCase _add;
  final RemoveFromWatchlistUseCase _remove;

  StreamSubscription<List<WatchlistItem>>? _subscription;

  void start() {
    _subscription?.cancel();
    emit(const WatchlistState(status: WatchlistStatus.loading));
    _subscription = _watchWatchlist().listen(
      (items) => emit(WatchlistState(status: WatchlistStatus.success, items: items)),
      onError: (Object error) => emit(WatchlistState(
        status: WatchlistStatus.failure,
        items: state.items,
        message: errorMessageOf(error),
      )),
    );
  }

  void reset() {
    _subscription?.cancel();
    _subscription = null;
    emit(const WatchlistState());
  }

  /// Adds or removes [item]; on success the result tells whether it is now saved.
  Future<Result<bool>> toggle(WatchlistItem item) async {
    final isSaved = state.contains(item.movieId);
    final result = isSaved ? await _remove(item.movieId) : await _add(item);
    return switch (result) {
      Ok() => Ok(!isSaved),
      Err(:final failure) => Err(failure),
    };
  }

  Future<Result<void>> remove(String movieId) => _remove(movieId);

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
