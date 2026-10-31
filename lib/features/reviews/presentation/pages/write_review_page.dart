import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/context_extensions.dart';
import '../../../../core/widgets/movie_poster.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../../core/widgets/star_rating.dart';
import '../../../../core/widgets/state_views.dart';
import '../../domain/usecases/submit_review_usecase.dart';
import '../cubit/write_review_cubit.dart';
import '../review_target.dart';

class WriteReviewPage extends StatelessWidget {
  const WriteReviewPage({super.key, required this.target});

  final ReviewTarget target;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<WriteReviewCubit>()..init(target),
      child: _WriteReviewView(target: target),
    );
  }
}

class _WriteReviewView extends StatefulWidget {
  const _WriteReviewView({required this.target});

  final ReviewTarget target;

  @override
  State<_WriteReviewView> createState() => _WriteReviewViewState();
}

class _WriteReviewViewState extends State<_WriteReviewView> {
  static const _ratingLabels = ['Tap a star to rate', 'Terrible', 'Bad', 'Okay', 'Good', 'Excellent'];

  final _formKey = GlobalKey<FormState>();
  final _contentController = TextEditingController();
  bool _prefilled = false;

  @override
  void dispose() {
    _contentController.dispose();
    super.dispose();
  }

  void _submit() {
    FocusScope.of(context).unfocus();
    final cubit = context.read<WriteReviewCubit>();
    if (cubit.state.rating == 0) {
      context.showSnack('Please select a rating first', isError: true);
      return;
    }
    if (!_formKey.currentState!.validate()) return;
    cubit.submit(_contentController.text);
  }

  void _onStateChanged(BuildContext context, WriteReviewState state) {
    switch (state.status) {
      case WriteReviewStatus.ready when !_prefilled:
        _prefilled = true;
        _contentController.text = state.existingReview?.content ?? '';
      case WriteReviewStatus.success:
        context.showSnack(state.isEditing ? 'Your review was updated' : 'Thanks for your review!');
        Navigator.pop(context);
      case WriteReviewStatus.failure:
        context.showSnack(state.message ?? 'Could not save your review', isError: true);
      default:
        break;
    }
  }

  String? _validateContent(String? value) {
    final length = value?.trim().length ?? 0;
    if (length < SubmitReviewUseCase.minContentLength) {
      return 'Please write at least ${SubmitReviewUseCase.minContentLength} characters';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<WriteReviewCubit, WriteReviewState>(
      listener: _onStateChanged,
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(title: Text(state.isEditing ? 'Edit review' : 'Write a review')),
          body: state.status == WriteReviewStatus.loading
              ? const LoadingView()
              : SafeArea(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _MovieHeader(target: widget.target),
                          const SizedBox(height: 32),
                          const Text(
                            'How would you rate it?',
                            textAlign: TextAlign.center,
                            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                          ),
                          const SizedBox(height: 12),
                          StarRatingInput(
                            value: state.rating,
                            onChanged: context.read<WriteReviewCubit>().setRating,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            _ratingLabels[state.rating],
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: state.rating == 0 ? AppColors.textSecondary : AppColors.primary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 28),
                          TextFormField(
                            controller: _contentController,
                            validator: _validateContent,
                            minLines: 6,
                            maxLines: 10,
                            maxLength: SubmitReviewUseCase.maxContentLength,
                            textCapitalization: TextCapitalization.sentences,
                            decoration: const InputDecoration(
                              hintText: 'What did you like or dislike? Would you recommend it?',
                              alignLabelWithHint: true,
                            ),
                          ),
                          const SizedBox(height: 20),
                          PrimaryButton(
                            label: state.isEditing ? 'Update review' : 'Post review',
                            icon: Icons.send_rounded,
                            isLoading: state.status == WriteReviewStatus.submitting,
                            onPressed: _submit,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
        );
      },
    );
  }
}

class _MovieHeader extends StatelessWidget {
  const _MovieHeader({required this.target});

  final ReviewTarget target;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          MoviePoster(
            url: target.posterUrl,
            title: target.movieTitle,
            width: 64,
            height: 92,
            borderRadius: 10,
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'You are reviewing',
                  style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
                ),
                const SizedBox(height: 4),
                Text(
                  target.movieTitle,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
