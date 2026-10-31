import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/result.dart';
import '../../../reviews/domain/entities/review.dart';
import '../../../reviews/domain/usecases/delete_review_usecase.dart';
import '../../../reviews/domain/usecases/watch_my_reviews_usecase.dart';

enum ProfileStatus { loading, success, failure }

class ProfileState extends Equatable {
  const ProfileState({this.status = ProfileStatus.loading, this.reviews = const [], this.message});

  final ProfileStatus status;
  final List<Review> reviews;
  final String? message;

  double get averageGivenRating {
    if (reviews.isEmpty) return 0;
    return reviews.fold<int>(0, (sum, review) => sum + review.rating) / reviews.length;
  }

  @override
  List<Object?> get props => [status, reviews, message];
}

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit(this._watchMyReviews, this._deleteReview) : super(const ProfileState());

  final WatchMyReviewsUseCase _watchMyReviews;
  final DeleteReviewUseCase _deleteReview;
  StreamSubscription<List<Review>>? _subscription;

  void start() {
    _subscription?.cancel();
    _subscription = _watchMyReviews().listen(
      (reviews) => emit(ProfileState(status: ProfileStatus.success, reviews: reviews)),
      onError: (Object error) => emit(ProfileState(
        status: ProfileStatus.failure,
        reviews: state.reviews,
        message: errorMessageOf(error),
      )),
    );
  }

  Future<Result<void>> deleteReview(Review review) => _deleteReview(review.id);

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
