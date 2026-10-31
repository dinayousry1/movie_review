import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/routing/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/context_extensions.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/utils/result.dart';
import '../../../../core/widgets/app_chip.dart';
import '../../../../core/widgets/section_header.dart';
import '../../../../core/widgets/state_views.dart';
import '../../../reviews/presentation/cubit/movie_reviews_cubit.dart';
import '../../../reviews/presentation/review_target.dart';
import '../../../reviews/presentation/widgets/review_card.dart';
import '../../../watchlist/domain/entities/watchlist_item.dart';
import '../../../watchlist/presentation/cubit/watchlist_cubit.dart';
import '../../domain/entities/movie.dart';
import '../cubit/movie_details_cubit.dart';
import '../widgets/cast_list.dart';
import '../widgets/movie_details_app_bar.dart';
import '../widgets/rating_overview.dart';

class MovieDetailsPage extends StatelessWidget {
  const MovieDetailsPage({super.key, required this.movieId});

  final String movieId;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => sl<MovieDetailsCubit>()..load(movieId)),
        BlocProvider(create: (_) => sl<MovieReviewsCubit>()..load(movieId)),
      ],
      child: BlocBuilder<MovieDetailsCubit, MovieDetailsState>(
        builder: (context, state) {
          final movie = state.movie;
          if (movie != null) return _MovieDetailsView(movie: movie);

          return Scaffold(
            appBar: AppBar(),
            body: state.status == MovieDetailsStatus.failure
                ? ErrorView(
                    message: state.message ?? 'Could not load this movie',
                    onRetry: () => context.read<MovieDetailsCubit>().load(movieId),
                  )
                : const LoadingView(),
          );
        },
      ),
    );
  }
}

ReviewTarget _targetOf(Movie movie) {
  return ReviewTarget(movieId: movie.id, movieTitle: movie.title, posterUrl: movie.posterUrl);
}

class _MovieDetailsView extends StatelessWidget {
  const _MovieDetailsView({required this.movie});

  final Movie movie;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          MovieDetailsAppBar(movie: movie, actions: [_WatchlistIconButton(movie: movie)]),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
            sliver: SliverList.list(
              children: [
                Text(
                  movie.title,
                  style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w800, height: 1.2),
                ),
                const SizedBox(height: 10),
                _MetaRow(movie: movie),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [for (final genre in movie.genres) AppChip(label: genre)],
                ),
                const SizedBox(height: 20),
                RatingOverview(movie: movie),
                const SizedBox(height: 20),
                _ActionButtons(movie: movie),
                const SizedBox(height: 28),
                const SectionHeader(title: 'Storyline'),
                const SizedBox(height: 8),
                Text(
                  movie.overview,
                  style: const TextStyle(color: Color(0xFF777B89), height: 1.6, fontSize: 15),
                ),
                if (movie.cast.isNotEmpty) ...[
                  const SizedBox(height: 28),
                  const SectionHeader(title: 'Cast'),
                  const SizedBox(height: 12),
                  CastList(cast: movie.cast),
                ],
                const SizedBox(height: 20),
                SectionHeader(
                  title: 'Reviews',
                  actionLabel: 'See all',
                  onAction: () => Navigator.pushNamed(
                    context,
                    AppRoutes.reviews,
                    arguments: _targetOf(movie),
                  ),
                ),
                const SizedBox(height: 8),
                const _ReviewsPreview(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MetaRow extends StatelessWidget {
  const _MetaRow({required this.movie});

  final Movie movie;

  @override
  Widget build(BuildContext context) {
    const style = TextStyle(color: AppColors.textSecondary, fontSize: 14);
    return Row(
      children: [
        const Icon(Icons.calendar_today_rounded, size: 15, color: AppColors.textSecondary),
        const SizedBox(width: 6),
        Text('${movie.releaseYear}', style: style),
        const SizedBox(width: 16),
        const Icon(Icons.schedule_rounded, size: 16, color: AppColors.textSecondary),
        const SizedBox(width: 6),
        Text(Formatters.duration(movie.durationMinutes), style: style),
      ],
    );
  }
}

WatchlistItem _toWatchlistItem(Movie movie) {
  return WatchlistItem(
    movieId: movie.id,
    title: movie.title,
    posterUrl: movie.posterUrl,
    rating: movie.rating,
    releaseYear: movie.releaseYear,
    genres: movie.genres,
    addedAt: DateTime.now(),
  );
}

Future<void> _toggleWatchlist(BuildContext context, Movie movie) async {
  final result = await context.read<WatchlistCubit>().toggle(_toWatchlistItem(movie));
  if (!context.mounted) return;
  switch (result) {
    case Ok(data: final saved):
      context.showSnack(saved ? 'Added to your watchlist' : 'Removed from your watchlist');
    case Err(:final failure):
      context.showSnack(failure.message, isError: true);
  }
}

class _WatchlistIconButton extends StatelessWidget {
  const _WatchlistIconButton({required this.movie});

  final Movie movie;

  @override
  Widget build(BuildContext context) {
    final saved = context.select((WatchlistCubit cubit) => cubit.state.contains(movie.id));
    return IconButton(
      tooltip: saved ? 'Remove from watchlist' : 'Add to watchlist',
      onPressed: () => _toggleWatchlist(context, movie),
      icon: Icon(
        saved ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
        color: saved ? AppColors.primary : AppColors.text,
      ),
    );
  }
}

class _ActionButtons extends StatelessWidget {
  const _ActionButtons({required this.movie});

  final Movie movie;

  @override
  Widget build(BuildContext context) {
    final saved = context.select((WatchlistCubit cubit) => cubit.state.contains(movie.id));
    final hasReview = context.select((MovieReviewsCubit cubit) => cubit.state.myReview != null);

    return Row(
      children: [
        Expanded(
          child: ElevatedButton.icon(
            onPressed: () => Navigator.pushNamed(
              context,
              AppRoutes.writeReview,
              arguments: _targetOf(movie),
            ),
            icon: Icon(hasReview ? Icons.edit_rounded : Icons.rate_review_rounded),
            label: Text(hasReview ? 'Edit review' : 'Write review'),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: OutlinedButton.icon(
            onPressed: () => _toggleWatchlist(context, movie),
            style: saved
                ? OutlinedButton.styleFrom(
                    foregroundColor: AppColors.accent,
                    side: const BorderSide(color: AppColors.accent, width: 1.4),
                  )
                : null,
            icon: Icon(saved ? Icons.bookmark_remove_rounded : Icons.bookmark_add_outlined),
            label: Text(saved ? 'Saved' : 'Watchlist'),
          ),
        ),
      ],
    );
  }
}

class _ReviewsPreview extends StatelessWidget {
  const _ReviewsPreview();

  static const _previewCount = 3;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MovieReviewsCubit, MovieReviewsState>(
      builder: (context, state) {
        if (state.status == ReviewsStatus.loading) {
          return const Padding(padding: EdgeInsets.all(24), child: LoadingView());
        }
        if (state.status == ReviewsStatus.failure) {
          return Text(
            state.message ?? 'Could not load reviews',
            style: const TextStyle(color: AppColors.textSecondary),
          );
        }
        if (state.reviews.isEmpty) {
          return Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Row(
              children: [
                Icon(Icons.chat_bubble_outline_rounded, color: AppColors.primary),
                SizedBox(width: 14),
                Expanded(
                  child: Text(
                    'No reviews yet. Be the first to share your opinion!',
                    style: TextStyle(color: AppColors.textSecondary),
                  ),
                ),
              ],
            ),
          );
        }

        return Column(
          children: [
            for (final review in state.reviews.take(_previewCount)) ...[
              ReviewCard(
                review: review,
                isMine: review.userId == state.currentUserId,
                maxLines: 4,
              ),
              const SizedBox(height: 12),
            ],
          ],
        );
      },
    );
  }
}
