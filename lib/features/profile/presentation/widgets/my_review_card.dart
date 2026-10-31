import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/routing/app_routes.dart';
import '../../../../core/routing/navigation_extensions.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/context_extensions.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/utils/result.dart';
import '../../../../core/widgets/movie_poster.dart';
import '../../../../core/widgets/star_rating.dart';
import '../../../reviews/domain/entities/review.dart';
import '../../../reviews/presentation/review_target.dart';
import '../cubit/profile_cubit.dart';

enum _ReviewAction { edit, delete }

/// One of the signed-in user's reviews, with edit and delete actions.
class MyReviewCard extends StatelessWidget {
  const MyReviewCard({super.key, required this.review});

  final Review review;

  Future<void> _onAction(BuildContext context, _ReviewAction action) async {
    switch (action) {
      case _ReviewAction.edit:
        Navigator.pushNamed(
          context,
          AppRoutes.writeReview,
          arguments: ReviewTarget(
            movieId: review.movieId,
            movieTitle: review.movieTitle,
            posterUrl: review.moviePosterUrl,
          ),
        );
      case _ReviewAction.delete:
        final confirmed = await context.confirm(
          title: 'Delete review',
          message: 'Delete your review of ${review.movieTitle}? This cannot be undone.',
          confirmLabel: 'Delete',
        );
        if (!confirmed || !context.mounted) return;

        final result = await context.read<ProfileCubit>().deleteReview(review);
        if (!context.mounted) return;
        switch (result) {
          case Ok():
            context.showSnack('Review deleted');
          case Err(:final failure):
            context.showSnack(failure.message, isError: true);
        }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => context.openMovie(review.movieId),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 12, 0, 12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MoviePoster(
                url: review.moviePosterUrl,
                title: review.movieTitle,
                width: 60,
                height: 88,
                borderRadius: 10,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      review.movieTitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        StarRating(value: review.rating.toDouble(), size: 14),
                        const SizedBox(width: 8),
                        Text(
                          Formatters.date(review.createdAt),
                          style: const TextStyle(color: AppColors.textSecondary, fontSize: 12),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      review.content,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(color: Color(0xFFD7DCE6), height: 1.4, fontSize: 13),
                    ),
                  ],
                ),
              ),
              PopupMenuButton<_ReviewAction>(
                icon: const Icon(Icons.more_vert_rounded, color: AppColors.textSecondary),
                onSelected: (action) => _onAction(context, action),
                itemBuilder: (_) => const [
                  PopupMenuItem(
                    value: _ReviewAction.edit,
                    child: ListTile(
                      leading: Icon(Icons.edit_rounded),
                      title: Text('Edit'),
                      contentPadding: EdgeInsets.zero,
                    ),
                  ),
                  PopupMenuItem(
                    value: _ReviewAction.delete,
                    child: ListTile(
                      leading: Icon(Icons.delete_outline_rounded, color: AppColors.accent),
                      title: Text('Delete', style: TextStyle(color: AppColors.accent)),
                      contentPadding: EdgeInsets.zero,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
