import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/section_header.dart';
import '../../../../core/widgets/state_views.dart';
import '../../../../core/widgets/user_avatar.dart';
import '../../../auth/presentation/cubit/auth_cubit.dart';
import '../cubit/home_cubit.dart';
import '../widgets/movie_list_tile.dart';
import '../widgets/trending_carousel.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key, required this.onSearchTap});

  final VoidCallback onSearchTap;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) {
            return switch (state.status) {
              HomeStatus.loading => const LoadingView(),
              HomeStatus.failure when state.trending.isEmpty && state.popular.isEmpty => ErrorView(
                  message: state.message ?? 'Could not load movies',
                  onRetry: context.read<HomeCubit>().load,
                ),
              _ => _HomeContent(state: state, onSearchTap: onSearchTap),
            };
          },
        ),
      ),
    );
  }
}

class _HomeContent extends StatelessWidget {
  const _HomeContent({required this.state, required this.onSearchTap});

  final HomeState state;
  final VoidCallback onSearchTap;

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: context.read<HomeCubit>().refresh,
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: _HomeHeader(onSearchTap: onSearchTap)),
          if (state.trending.isNotEmpty) ...[
            const SliverPadding(
              padding: EdgeInsets.fromLTRB(20, 24, 20, 12),
              sliver: SliverToBoxAdapter(child: SectionHeader(title: 'Trending Now')),
            ),
            SliverToBoxAdapter(child: TrendingCarousel(movies: state.trending)),
          ],
          const SliverPadding(
            padding: EdgeInsets.fromLTRB(20, 28, 20, 12),
            sliver: SliverToBoxAdapter(child: SectionHeader(title: 'Popular Movies')),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
            sliver: SliverList.separated(
              itemCount: state.popular.length,
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (_, index) => MovieListTile(movie: state.popular[index], rank: index + 1),
            ),
          ),
        ],
      ),
    );
  }
}

class _HomeHeader extends StatelessWidget {
  const _HomeHeader({required this.onSearchTap});

  final VoidCallback onSearchTap;

  @override
  Widget build(BuildContext context) {
    final name = context.select((AuthCubit cubit) => cubit.state.user?.name ?? '');
    final firstName = name.split(' ').first;

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Hello, $firstName 👋',
                      style: const TextStyle(color: AppColors.textSecondary, fontSize: 15),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'What do you want to watch?',
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
                    ),
                  ],
                ),
              ),
              UserAvatar(name: name, radius: 24),
            ],
          ),
          const SizedBox(height: 20),
          GestureDetector(
            onTap: onSearchTap,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
              decoration: BoxDecoration(
                color: AppColors.card,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.divider),
              ),
              child: const Row(
                children: [
                  Icon(Icons.search_rounded, color: AppColors.textSecondary),
                  SizedBox(width: 12),
                  Text('Search movies, actors...', style: TextStyle(color: AppColors.textSecondary)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
