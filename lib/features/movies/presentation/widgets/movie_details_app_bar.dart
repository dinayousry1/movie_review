import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/movie_poster.dart';
import '../../domain/entities/movie.dart';

/// Collapsing poster header for the movie details screen.
class MovieDetailsAppBar extends StatelessWidget {
  const MovieDetailsAppBar({super.key, required this.movie, required this.actions});

  final Movie movie;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 460,
      pinned: true,
      stretch: true,
      backgroundColor: AppColors.background,
      leading: const Padding(
        padding: EdgeInsets.all(8),
        child: _CircleButton(child: BackButton(color: AppColors.text)),
      ),
      actions: [
        for (final action in actions)
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: _CircleButton(child: action),
          ),
      ],
      flexibleSpace: FlexibleSpaceBar(
        stretchModes: const [StretchMode.zoomBackground],
        background: Stack(
          fit: StackFit.expand,
          children: [
            MoviePoster(url: movie.headerImageUrl, title: movie.title, borderRadius: 0),
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: [0, 0.3, 0.65, 1],
                  colors: [
                    Color(0x99000000),
                    Colors.transparent,
                    Color(0x8010131C),
                    AppColors.background,
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CircleButton extends StatelessWidget {
  const _CircleButton({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.background.withValues(alpha: 0.6),
        shape: BoxShape.circle,
      ),
      child: child,
    );
  }
}
