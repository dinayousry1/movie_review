import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/result.dart';
import '../../domain/entities/review.dart';
import '../../domain/usecases/get_my_review_usecase.dart';
import '../../domain/usecases/submit_review_usecase.dart';
import '../review_target.dart';

enum WriteReviewStatus { loading, ready, submitting, success, failure }

class WriteReviewState extends Equatable {
  const WriteReviewState({
    this.status = WriteReviewStatus.loading,
    this.rating = 0,
    this.existingReview,
    this.message,
  });

  final WriteReviewStatus status;
  final int rating;
  final Review? existingReview;
  final String? message;

  bool get isEditing => existingReview != null;

  WriteReviewState copyWith({
    WriteReviewStatus? status,
    int? rating,
    Review? existingReview,
    String? message,
  }) {
    return WriteReviewState(
      status: status ?? this.status,
      rating: rating ?? this.rating,
      existingReview: existingReview ?? this.existingReview,
      message: message,
    );
  }

  @override
  List<Object?> get props => [status, rating, existingReview, message];
}

class WriteReviewCubit extends Cubit<WriteReviewState> {
  WriteReviewCubit(this._getMyReview, this._submitReview) : super(const WriteReviewState());

  final GetMyReviewUseCase _getMyReview;
  final SubmitReviewUseCase _submitReview;

  late ReviewTarget _target;

  Future<void> init(ReviewTarget target) async {
    _target = target;
    final result = await _getMyReview(target.movieId);
    emit(switch (result) {
      Ok(data: final review?) => WriteReviewState(
          status: WriteReviewStatus.ready,
          rating: review.rating,
          existingReview: review,
        ),
      _ => const WriteReviewState(status: WriteReviewStatus.ready),
    });
  }

  void setRating(int rating) => emit(state.copyWith(status: WriteReviewStatus.ready, rating: rating));

  Future<void> submit(String content) async {
    emit(state.copyWith(status: WriteReviewStatus.submitting));
    final result = await _submitReview(
      SubmitReviewParams(
        movieId: _target.movieId,
        movieTitle: _target.movieTitle,
        moviePosterUrl: _target.posterUrl,
        rating: state.rating,
        content: content,
      ),
    );
    emit(switch (result) {
      Ok() => state.copyWith(status: WriteReviewStatus.success),
      Err(:final failure) => state.copyWith(
          status: WriteReviewStatus.failure,
          message: failure.message,
        ),
    });
  }
}
