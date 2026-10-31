import 'package:flutter/material.dart';

import '../../../../core/routing/navigation_extensions.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/movie_poster.dart';
import '../../../../core/widgets/rating_badge.dart';
import '../../domain/entities/movie.dart';

class TrendingCarousel extends StatefulWidget {
  const TrendingCarousel({super.key, required this.movies});

  final List<Movie> movies;

  @override
  State<TrendingCarousel> createState() => _TrendingCarouselState();
}

class _TrendingCarouselState extends State<TrendingCarousel> {
  final _controller = PageController(viewportFraction: 0.66);
  int _current = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 410,
      child: PageView.builder(
        controller: _controller,
        itemCount: widget.movies.length,
        onPageChanged: (index) => setState(() => _current = index),
        itemBuilder: (context, index) {
          final movie = widget.movies[index];
          return AnimatedScale(
            scale: index == _current ? 1 : 0.88,
            duration: const Duration(milliseconds: 250),
            child: GestureDetector(
              onTap: () => context.openMovie(movie.id),
              child: _TrendingItem(movie: movie, rank: index + 1),
            ),
          );
        },
      ),
    );
  }
}

class _TrendingItem extends StatelessWidget {
  const _TrendingItem({required this.movie, required this.rank});

  final Movie movie;
  final int rank;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Stack(
              fit: StackFit.expand,
              children: [
                MoviePoster(url: movie.posterUrl, title: movie.title, borderRadius: 22),
                Positioned(
                  top: 12,
                  left: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: AppColors.accent,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      '#$rank Trending',
                      style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w800),
                    ),
                  ),
                ),
                Positioned(
                  top: 12,
                  right: 12,
                  child: RatingBadge(rating: movie.rating, onDark: true),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Text(
            movie.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 4),
          Text(
            '${movie.releaseYear} • ${movie.genres.take(2).join(', ')}',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(color: AppColors.textSecondary, fontSize: 13),
          ),
        ],
      ),
    );
  }
}
