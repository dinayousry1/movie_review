import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/routing/navigation_extensions.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/context_extensions.dart';
import '../../../../core/utils/result.dart';
import '../../../../core/widgets/movie_poster.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../../core/widgets/rating_badge.dart';
import '../../../../core/widgets/state_views.dart';
import '../../domain/entities/watchlist_item.dart';
import '../cubit/watchlist_cubit.dart';

class WatchlistPage extends StatelessWidget {
  const WatchlistPage({super.key, required this.onExplore});

  final VoidCallback onExplore;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Watchlist'),
        actions: [
          BlocSelector<WatchlistCubit, WatchlistState, int>(
            selector: (state) => state.items.length,
            builder: (context, count) => count == 0
                ? const SizedBox.shrink()
                : Padding(
                    padding: const EdgeInsets.only(right: 20),
                    child: Center(
                      child: Text(
                        '$count saved',
                        style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
          ),
        ],
      ),
      body: BlocBuilder<WatchlistCubit, WatchlistState>(
        builder: (context, state) {
          if (state.status == WatchlistStatus.loading) return const LoadingView();
          if (state.status == WatchlistStatus.failure && state.items.isEmpty) {
            return ErrorView(
              message: state.message ?? 'Could not load your watchlist',
              onRetry: context.read<WatchlistCubit>().start,
            );
          }
          if (state.items.isEmpty) {
            return EmptyView(
              icon: Icons.bookmark_border_rounded,
              title: 'Your watchlist is empty',
              subtitle: 'Save movies you want to watch later and they will show up here.',
              action: SizedBox(
                width: 210,
                child: PrimaryButton(
                  label: 'Explore movies',
                  icon: Icons.search_rounded,
                  onPressed: onExplore,
                ),
              ),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
            itemCount: state.items.length,
            separatorBuilder: (_, _) => const SizedBox(height: 12),
            itemBuilder: (_, index) => _WatchlistTile(item: state.items[index]),
          );
        },
      ),
    );
  }
}

class _WatchlistTile extends StatelessWidget {
  const _WatchlistTile({required this.item});

  final WatchlistItem item;

  Future<void> _remove(BuildContext context) async {
    final result = await context.read<WatchlistCubit>().remove(item.movieId);
    if (!context.mounted) return;
    switch (result) {
      case Ok():
        context.showSnack('${item.title} removed from your watchlist');
      case Err(:final failure):
        context.showSnack(failure.message, isError: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => context.openMovie(item.movieId),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            children: [
              MoviePoster(
                url: item.posterUrl,
                title: item.title,
                width: 76,
                height: 110,
                borderRadius: 12,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '${item.releaseYear} • ${item.genres.join(', ')}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(color: AppColors.textSecondary, fontSize: 13),
                    ),
                    const SizedBox(height: 10),
                    RatingBadge(rating: item.rating),
                  ],
                ),
              ),
              IconButton(
                tooltip: 'Remove',
                onPressed: () => _remove(context),
                icon: const Icon(Icons.bookmark_remove_rounded, color: AppColors.accent),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
