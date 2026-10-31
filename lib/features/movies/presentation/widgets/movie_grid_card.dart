import 'package:flutter/material.dart';

import '../../../../core/routing/navigation_extensions.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/movie_poster.dart';
import '../../../../core/widgets/rating_badge.dart';
import '../../domain/entities/movie.dart';

class MovieGridCard extends StatelessWidget {
  const MovieGridCard({super.key, required this.movie});

  final Movie movie;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.openMovie(movie.id),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Stack(
              fit: StackFit.expand,
              children: [
                MoviePoster(url: movie.posterUrl, title: movie.title),
                Positioned(
                  top: 8,
                  right: 8,
                  child: RatingBadge(rating: movie.rating, onDark: true),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            movie.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
          ),
          const SizedBox(height: 2),
          Text(
            '${movie.releaseYear} • ${movie.genres.first}',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(color: AppColors.textSecondary, fontSize: 12),
          ),
        ],
      ),
    );
  }
}
