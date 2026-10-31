import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_chip.dart';
import '../../../../core/widgets/state_views.dart';
import '../../domain/entities/movie_filter.dart';
import '../cubit/explore_cubit.dart';
import '../widgets/movie_grid_card.dart';

class ExplorePage extends StatefulWidget {
  const ExplorePage({super.key});

  @override
  State<ExplorePage> createState() => _ExplorePageState();
}

class _ExplorePageState extends State<ExplorePage> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _clearSearch() {
    _searchController.clear();
    context.read<ExploreCubit>().search('');
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(20, 16, 20, 16),
              child: Text('Explore', style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800)),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: TextField(
                controller: _searchController,
                textInputAction: TextInputAction.search,
                onChanged: (query) {
                  context.read<ExploreCubit>().search(query);
                  setState(() {});
                },
                decoration: InputDecoration(
                  hintText: 'Search by title or actor',
                  prefixIcon: const Icon(Icons.search_rounded),
                  suffixIcon: _searchController.text.isEmpty
                      ? null
                      : IconButton(icon: const Icon(Icons.close_rounded), onPressed: _clearSearch),
                ),
              ),
            ),
            const SizedBox(height: 16),
            const _GenreFilter(),
            const _ResultsHeader(),
            const Expanded(child: _Results()),
          ],
        ),
      ),
    );
  }
}

class _GenreFilter extends StatelessWidget {
  const _GenreFilter();

  @override
  Widget build(BuildContext context) {
    final genres = context.select((ExploreCubit cubit) => cubit.state.genres);
    final selected = context.select((ExploreCubit cubit) => cubit.state.filter.genre);
    final cubit = context.read<ExploreCubit>();

    return SizedBox(
      height: 38,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        children: [
          AppChip(label: 'All', selected: selected == null, onTap: () => cubit.selectGenre(null)),
          for (final genre in genres) ...[
            const SizedBox(width: 8),
            AppChip(
              label: genre,
              selected: selected == genre,
              onTap: () => cubit.selectGenre(genre),
            ),
          ],
        ],
      ),
    );
  }
}

class _ResultsHeader extends StatelessWidget {
  const _ResultsHeader();

  @override
  Widget build(BuildContext context) {
    final count = context.select((ExploreCubit cubit) => cubit.state.results.length);
    final sort = context.select((ExploreCubit cubit) => cubit.state.filter.sort);

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 8, 0),
      child: Row(
        children: [
          Expanded(
            child: Text(
              '$count ${count == 1 ? 'movie' : 'movies'}',
              style: const TextStyle(color: AppColors.textSecondary),
            ),
          ),
          PopupMenuButton<MovieSort>(
            initialValue: sort,
            onSelected: context.read<ExploreCubit>().changeSort,
            itemBuilder: (_) => [
              for (final option in MovieSort.values)
                PopupMenuItem(value: option, child: Text(option.label)),
            ],
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  const Icon(Icons.sort_rounded, color: AppColors.primary, size: 20),
                  const SizedBox(width: 6),
                  Text(
                    sort.label,
                    style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Results extends StatelessWidget {
  const _Results();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ExploreCubit, ExploreState>(
      builder: (context, state) {
        final cubit = context.read<ExploreCubit>();

        if (state.status == ExploreStatus.loading) return const LoadingView();
        if (state.status == ExploreStatus.failure && state.catalog.isEmpty) {
          return ErrorView(message: state.message ?? 'Could not load movies', onRetry: cubit.load);
        }

        return RefreshIndicator(
          onRefresh: cubit.load,
          child: state.results.isEmpty
              ? ListView(
                  children: const [
                    SizedBox(height: 40),
                    EmptyView(
                      icon: Icons.movie_filter_outlined,
                      title: 'No movies found',
                      subtitle: 'Try a different search term or genre.',
                    ),
                  ],
                )
              : GridView.builder(
                  padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 20,
                    crossAxisSpacing: 16,
                    childAspectRatio: 0.56,
                  ),
                  itemCount: state.results.length,
                  itemBuilder: (_, index) => MovieGridCard(movie: state.results[index]),
                ),
        );
      },
    );
  }
}
