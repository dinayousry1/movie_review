import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/routing/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_chip.dart';
import '../../../../core/widgets/state_views.dart';
import '../cubit/movie_reviews_cubit.dart';
import '../review_target.dart';
import '../widgets/rating_summary.dart';
import '../widgets/review_card.dart';

class ReviewsPage extends StatelessWidget {
  const ReviewsPage({super.key, required this.target});

  final ReviewTarget target;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<MovieReviewsCubit>()..load(target.movieId),
      child: _ReviewsView(target: target),
    );
  }
}

class _ReviewsView extends StatelessWidget {
  const _ReviewsView({required this.target});

  final ReviewTarget target;

  @override
  Widget build(BuildContext context) {
    final hasReview = context.select((MovieReviewsCubit cubit) => cubit.state.myReview != null);

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Reviews'),
            Text(
              target.movieTitle,
              style: const TextStyle(
                fontSize: 13,
                color: AppColors.textSecondary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.background,
        onPressed: () => Navigator.pushNamed(context, AppRoutes.writeReview, arguments: target),
        icon: Icon(hasReview ? Icons.edit_rounded : Icons.rate_review_rounded),
        label: Text(
          hasReview ? 'Edit your review' : 'Write a review',
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      body: BlocBuilder<MovieReviewsCubit, MovieReviewsState>(
        builder: (context, state) {
          return switch (state.status) {
            ReviewsStatus.loading => const LoadingView(),
            ReviewsStatus.failure => ErrorView(
                message: state.message ?? 'Could not load reviews',
                onRetry: () => context.read<MovieReviewsCubit>().load(target.movieId),
              ),
            ReviewsStatus.success => _ReviewsList(state: state),
          };
        },
      ),
    );
  }
}

class _ReviewsList extends StatelessWidget {
  const _ReviewsList({required this.state});

  final MovieReviewsState state;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<MovieReviewsCubit>();

    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
          sliver: SliverToBoxAdapter(child: RatingSummary(stats: state.stats)),
        ),
        if (state.reviews.isEmpty)
          const SliverFillRemaining(
            hasScrollBody: false,
            child: EmptyView(
              icon: Icons.chat_bubble_outline_rounded,
              title: 'No reviews yet',
              subtitle: 'Be the first to tell others what you think about this movie.',
            ),
          )
        else ...[
          SliverToBoxAdapter(
            child: SizedBox(
              height: 38,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                children: [
                  for (final sort in ReviewSort.values) ...[
                    AppChip(
                      label: sort.label,
                      selected: state.sort == sort,
                      onTap: () => cubit.changeSort(sort),
                    ),
                    const SizedBox(width: 8),
                  ],
                ],
              ),
            ),
          ),
          SliverPadding(
            // Bottom padding keeps the last card clear of the FAB.
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 96),
            sliver: SliverList.separated(
              itemCount: state.reviews.length,
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (_, index) {
                final review = state.reviews[index];
                return ReviewCard(review: review, isMine: review.userId == state.currentUserId);
              },
            ),
          ),
        ],
      ],
    );
  }
}
