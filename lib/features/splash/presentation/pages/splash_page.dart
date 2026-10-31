import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/routing/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_logo.dart';
import '../cubit/splash_cubit.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  void _navigate(BuildContext context, SplashDestination? destination) {
    final route = switch (destination) {
      SplashDestination.onboarding => AppRoutes.onboarding,
      SplashDestination.login => AppRoutes.login,
      SplashDestination.main => AppRoutes.main,
      null => null,
    };
    if (route != null) Navigator.pushReplacementNamed(context, route);
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<SplashCubit>()..start(),
      child: BlocListener<SplashCubit, SplashDestination?>(
        listener: _navigate,
        // Dark status bar icons stay visible on the light background.
        child: AnnotatedRegion<SystemUiOverlayStyle>(
          value: SystemUiOverlayStyle.dark.copyWith(statusBarColor: Colors.transparent),
          child: Scaffold(
            backgroundColor: AppColors.background,
            body: Stack(
              fit: StackFit.expand,
              children: [
                const DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [AppColors.cardLight, AppColors.background],
                    ),
                  ),
                ),
                const Positioned(
                  top: -90,
                  right: -70,
                  child: _GlowCircle(color: AppColors.primary, size: 260),
                ),
                const Positioned(
                  bottom: -110,
                  left: -80,
                  child: _GlowCircle(color: AppColors.accent, size: 280),
                ),
                SafeArea(
                  child: Column(
                    children: [
                      const Spacer(),
                      TweenAnimationBuilder<double>(
                        tween: Tween(begin: 0, end: 1),
                        duration: const Duration(milliseconds: 1200),
                        curve: Curves.easeOutBack,
                        builder: (context, value, child) => Opacity(
                          opacity: value.clamp(0, 1),
                          child: Transform.scale(scale: 0.6 + 0.4 * value, child: child),
                        ),
                        child: const _Branding(),
                      ),
                      const Spacer(),
                      const SizedBox.square(
                        dimension: 28,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.6,
                          strokeCap: StrokeCap.round,
                          color: AppColors.primary,
                          backgroundColor: AppColors.divider,
                        ),
                      ),
                      const SizedBox(height: 48),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Branding extends StatelessWidget {
  const _Branding();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const AppLogo(size: 112),
        const SizedBox(height: 28),
        const Text.rich(
          TextSpan(
            children: [
              TextSpan(text: 'Movie '),
              TextSpan(text: 'Review', style: TextStyle(color: AppColors.primary)),
            ],
          ),
          style: TextStyle(
            color: AppColors.text,
            fontSize: 34,
            fontWeight: FontWeight.w800,
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 12),
        Container(
          width: 44,
          height: 4,
          decoration: BoxDecoration(
            color: AppColors.accent,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(height: 12),
        const Text(
          'Rate. Review. Remember.',
          style: TextStyle(
            color: AppColors.textSecondary,
            fontSize: 15,
            letterSpacing: 1.2,
          ),
        ),
      ],
    );
  }
}

/// Soft, fading color blob used to decorate the background.
class _GlowCircle extends StatelessWidget {
  const _GlowCircle({required this.color, required this.size});

  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [color.withValues(alpha: 0.18), color.withValues(alpha: 0)],
        ),
      ),
    );
  }
}
