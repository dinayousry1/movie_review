import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/routing/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/primary_button.dart';
import '../cubit/onboarding_cubit.dart';
import '../widgets/onboarding_slide.dart';
import '../widgets/page_indicator.dart';

const _slides = [
  OnboardingSlideData(
    icon: Icons.movie_filter_rounded,
    title: 'Discover Great Movies',
    description: 'Browse trending and popular titles, search by name and filter by genre.',
    color: AppColors.primary,
  ),
  OnboardingSlideData(
    icon: Icons.rate_review_rounded,
    title: 'Share Your Opinion',
    description: 'Rate the movies you have watched and write reviews for other movie fans.',
    color: AppColors.accent,
  ),
  OnboardingSlideData(
    icon: Icons.bookmark_rounded,
    title: 'Build Your Watchlist',
    description: 'Save movies for later so you always know what to watch next.',
    color: AppColors.primary,
  ),
];

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<OnboardingCubit>(),
      child: const _OnboardingView(),
    );
  }
}

class _OnboardingView extends StatefulWidget {
  const _OnboardingView();

  @override
  State<_OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<_OnboardingView> {
  final _pageController = PageController();

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _finish() async {
    await context.read<OnboardingCubit>().complete();
    if (!mounted) return;
    Navigator.pushReplacementNamed(context, AppRoutes.login);
  }

  void _next(int current) {
    if (current == _slides.length - 1) {
      _finish();
      return;
    }
    _pageController.nextPage(
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final current = context.watch<OnboardingCubit>().state;
    final isLast = current == _slides.length - 1;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: AnimatedOpacity(
                opacity: isLast ? 0 : 1,
                duration: const Duration(milliseconds: 200),
                child: TextButton(
                  onPressed: isLast ? null : _finish,
                  child: const Text('Skip'),
                ),
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _slides.length,
                onPageChanged: context.read<OnboardingCubit>().pageChanged,
                itemBuilder: (_, index) => OnboardingSlide(data: _slides[index]),
              ),
            ),
            PageIndicator(count: _slides.length, current: current),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
              child: PrimaryButton(
                label: isLast ? 'Get Started' : 'Next',
                onPressed: () => _next(current),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
