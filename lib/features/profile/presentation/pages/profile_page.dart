import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/routing/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/section_header.dart';
import '../../../../core/widgets/state_views.dart';
import '../../../../core/utils/context_extensions.dart';
import '../../../../core/widgets/user_avatar.dart';
import '../../../auth/presentation/cubit/auth_cubit.dart';
import '../../../watchlist/presentation/cubit/watchlist_cubit.dart';
import '../cubit/profile_cubit.dart';
import '../widgets/my_review_card.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  Future<void> _logout(BuildContext context) async {
    final confirmed = await context.confirm(
      title: 'Log out',
      message: 'Are you sure you want to log out?',
      confirmLabel: 'Log out',
    );
    if (!confirmed || !context.mounted) return;

    await context.read<AuthCubit>().logout();
    if (!context.mounted) return;
    Navigator.pushNamedAndRemoveUntil(context, AppRoutes.login, (_) => false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        actions: [
          IconButton(
            tooltip: 'Log out',
            onPressed: () => _logout(context),
            icon: const Icon(Icons.logout_rounded, color: AppColors.accent),
          ),
        ],
      ),
      body: BlocBuilder<ProfileCubit, ProfileState>(
        builder: (context, state) {
          return CustomScrollView(
            slivers: [
              const SliverToBoxAdapter(child: _ProfileHeader()),
              SliverToBoxAdapter(child: _StatsRow(state: state)),
              const SliverPadding(
                padding: EdgeInsets.fromLTRB(20, 28, 20, 12),
                sliver: SliverToBoxAdapter(child: SectionHeader(title: 'My Reviews')),
              ),
              ..._buildReviews(context, state),
            ],
          );
        },
      ),
    );
  }

  List<Widget> _buildReviews(BuildContext context, ProfileState state) {
    if (state.status == ProfileStatus.loading) {
      return const [SliverToBoxAdapter(child: Padding(padding: EdgeInsets.all(32), child: LoadingView()))];
    }
    if (state.status == ProfileStatus.failure && state.reviews.isEmpty) {
      return [
        SliverToBoxAdapter(
          child: ErrorView(
            message: state.message ?? 'Could not load your reviews',
            onRetry: context.read<ProfileCubit>().start,
          ),
        ),
      ];
    }
    if (state.reviews.isEmpty) {
      return const [
        SliverToBoxAdapter(
          child: EmptyView(
            icon: Icons.rate_review_outlined,
            title: 'No reviews yet',
            subtitle: 'Movies you review will appear here.',
          ),
        ),
      ];
    }
    return [
      SliverPadding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
        sliver: SliverList.separated(
          itemCount: state.reviews.length,
          separatorBuilder: (_, _) => const SizedBox(height: 12),
          itemBuilder: (_, index) => MyReviewCard(review: state.reviews[index]),
        ),
      ),
    ];
  }
}

class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader();

  @override
  Widget build(BuildContext context) {
    final user = context.select((AuthCubit cubit) => cubit.state.user);

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.primary, width: 2),
            ),
            child: UserAvatar(name: user?.name ?? '', radius: 46),
          ),
          const SizedBox(height: 14),
          Text(
            user?.name ?? '',
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 4),
          Text(user?.email ?? '', style: const TextStyle(color: AppColors.textSecondary)),
        ],
      ),
    );
  }
}

class _StatsRow extends StatelessWidget {
  const _StatsRow({required this.state});

  final ProfileState state;

  @override
  Widget build(BuildContext context) {
    final watchlistCount = context.select((WatchlistCubit cubit) => cubit.state.items.length);

    return Container(
      margin: const EdgeInsets.fromLTRB(20, 24, 20, 0),
      padding: const EdgeInsets.symmetric(vertical: 18),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          _Stat(value: '${state.reviews.length}', label: 'Reviews'),
          const _Divider(),
          _Stat(value: '$watchlistCount', label: 'Watchlist'),
          const _Divider(),
          _Stat(
            value: state.reviews.isEmpty ? '–' : Formatters.rating(state.averageGivenRating),
            label: 'Avg. rating',
          ),
        ],
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(
              color: AppColors.primary,
              fontSize: 22,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 4),
          Text(label, style: const TextStyle(color: AppColors.textSecondary, fontSize: 13)),
        ],
      ),
    );
  }
}

class _Divider extends StatelessWidget {
  const _Divider();

  @override
  Widget build(BuildContext context) {
    return Container(width: 1, height: 36, color: AppColors.divider);
  }
}
