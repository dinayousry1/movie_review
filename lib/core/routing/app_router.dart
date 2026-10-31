import 'package:flutter/material.dart';

import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/register_page.dart';
import '../../features/main/presentation/pages/main_shell_page.dart';
import '../../features/movies/presentation/pages/movie_details_page.dart';
import '../../features/onboarding/presentation/pages/onboarding_page.dart';
import '../../features/reviews/presentation/pages/reviews_page.dart';
import '../../features/reviews/presentation/pages/write_review_page.dart';
import '../../features/reviews/presentation/review_target.dart';
import '../../features/splash/presentation/pages/splash_page.dart';
import 'app_routes.dart';

abstract final class AppRouter {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    final page = switch ((settings.name, settings.arguments)) {
      (AppRoutes.splash, _) => const SplashPage(),
      (AppRoutes.onboarding, _) => const OnboardingPage(),
      (AppRoutes.login, _) => const LoginPage(),
      (AppRoutes.register, _) => const RegisterPage(),
      (AppRoutes.main, _) => const MainShellPage(),
      (AppRoutes.movieDetails, final String movieId) => MovieDetailsPage(movieId: movieId),
      (AppRoutes.reviews, final ReviewTarget target) => ReviewsPage(target: target),
      (AppRoutes.writeReview, final ReviewTarget target) => WriteReviewPage(target: target),
      _ => _UnknownRoutePage(name: settings.name),
    };
    return MaterialPageRoute(builder: (_) => page, settings: settings);
  }
}

class _UnknownRoutePage extends StatelessWidget {
  const _UnknownRoutePage({required this.name});

  final String? name;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(child: Text('No page found for "$name"')),
    );
  }
}
