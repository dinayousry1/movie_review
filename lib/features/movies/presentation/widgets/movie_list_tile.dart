import 'package:flutter/material.dart';

import '../../../../core/routing/navigation_extensions.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/movie_poster.dart';
import '../../../../core/widgets/rating_badge.dart';
import '../../domain/entities/movie.dart';

class MovieListTile extends StatelessWidget {
  const MovieListTile({super.key, required this.movie, this.rank});

  final Movie movie;
  final int? rank;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => context.openMovie(movie.id),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            children: [
              if (rank != null)
                SizedBox(
                  width: 34,
                  child: Text(
                    '$rank',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: AppColors.primary,
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              MoviePoster(
                url: movie.posterUrl,
                title: movie.title,
                width: 72,
                height: 104,
                borderRadius: 12,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      movie.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '${movie.releaseYear} • ${Formatters.duration(movie.durationMinutes)}',
                      style: const TextStyle(color: AppColors.textSecondary, fontSize: 13),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      movie.genres.join(', '),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(color: AppColors.textSecondary, fontSize: 13),
                    ),
                    const SizedBox(height: 10),
                    RatingBadge(rating: movie.rating),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right_rounded, color: AppColors.textSecondary),
            ],
          ),
        ),
      ),
    );
  }
}
