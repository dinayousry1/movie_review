import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/result.dart';
import '../../../auth/domain/usecases/get_current_user_usecase.dart';
import '../../domain/entities/review.dart';
import '../../domain/entities/review_stats.dart';
import '../../domain/usecases/watch_movie_reviews_usecase.dart';

enum ReviewsStatus { loading, success, failure }

enum ReviewSort {
  newest('Newest'),
  highest('Highest'),
  lowest('Lowest');

  const ReviewSort(this.label);

  final String label;
}

class MovieReviewsState extends Equatable {
  const MovieReviewsState({
    this.status = ReviewsStatus.loading,
    this.reviews = const [],
    this.stats = ReviewStats.empty,
    this.sort = ReviewSort.newest,
    this.currentUserId,
    this.message,
  });

  final ReviewsStatus status;
  final List<Review> reviews;
  final ReviewStats stats;
  final ReviewSort sort;
  final String? currentUserId;
  final String? message;

  Review? get myReview {
    for (final review in reviews) {
      if (review.userId == currentUserId) return review;
    }
    return null;
  }

  MovieReviewsState copyWith({
    ReviewsStatus? status,
    List<Review>? reviews,
    ReviewStats? stats,
    ReviewSort? sort,
    String? message,
  }) {
    return MovieReviewsState(
      status: status ?? this.status,
      reviews: reviews ?? this.reviews,
      stats: stats ?? this.stats,
      sort: sort ?? this.sort,
      currentUserId: currentUserId,
      message: message,
    );
  }

  @override
  List<Object?> get props => [status, reviews, stats, sort, currentUserId, message];
}

class MovieReviewsCubit extends Cubit<MovieReviewsState> {
  MovieReviewsCubit(this._watchMovieReviews, GetCurrentUserUseCase getCurrentUser)
      : super(MovieReviewsState(currentUserId: getCurrentUser()?.id));

  final WatchMovieReviewsUseCase _watchMovieReviews;
  StreamSubscription<List<Review>>? _subscription;

  void load(String movieId) {
    _subscription?.cancel();
    _subscription = _watchMovieReviews(movieId).listen(
      (reviews) => emit(state.copyWith(
        status: ReviewsStatus.success,
        reviews: _sorted(reviews, state.sort),
        stats: ReviewStats.fromReviews(reviews),
      )),
      onError: (Object error) => emit(state.copyWith(
        status: ReviewsStatus.failure,
        message: errorMessageOf(error),
      )),
    );
  }

  void changeSort(ReviewSort sort) {
    emit(state.copyWith(sort: sort, reviews: _sorted(state.reviews, sort)));
  }

  List<Review> _sorted(List<Review> reviews, ReviewSort sort) {
    final sorted = [...reviews];
    switch (sort) {
      case ReviewSort.newest:
        sorted.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      case ReviewSort.highest:
        sorted.sort((a, b) => b.rating.compareTo(a.rating));
      case ReviewSort.lowest:
        sorted.sort((a, b) => a.rating.compareTo(b.rating));
    }
    return sorted;
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
