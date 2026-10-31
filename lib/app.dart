import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/config/flavor.dart';
import 'core/di/injection.dart';
import 'core/routing/app_router.dart';
import 'core/routing/app_routes.dart';
import 'core/theme/app_colors.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/presentation/cubit/auth_cubit.dart';
import 'features/watchlist/presentation/cubit/watchlist_cubit.dart';

class MovieReviewApp extends StatelessWidget {
  const MovieReviewApp({super.key, required this.flavor});

  final Flavor flavor;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => sl<AuthCubit>(), lazy: false),
        BlocProvider(create: (_) => sl<WatchlistCubit>()),
      ],
      // Keeps the watchlist subscription tied to the signed-in user.
      child: BlocListener<AuthCubit, AuthState>(
        listenWhen: (previous, current) => previous.user?.id != current.user?.id,
        listener: (context, state) {
          final watchlist = context.read<WatchlistCubit>();
          state.status == AuthStatus.authenticated ? watchlist.start() : watchlist.reset();
        },
        child: MaterialApp(
          title: flavor.appTitle,
          debugShowCheckedModeBanner: false,
          theme: AppTheme.dark,
          darkTheme: AppTheme.dark,
          themeMode: ThemeMode.dark,
          initialRoute: AppRoutes.splash,
          onGenerateRoute: AppRouter.onGenerateRoute,
          builder: (context, child) => _FlavorBanner(flavor: flavor, child: child!),
        ),
      ),
    );
  }
}

/// Marks dev and staging builds so they are never mistaken for production.
class _FlavorBanner extends StatelessWidget {
  const _FlavorBanner({required this.flavor, required this.child});

  final Flavor flavor;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final label = flavor.bannerLabel;
    if (label == null) return child;
    return Banner(
      message: label,
      location: BannerLocation.topEnd,
      color: AppColors.accent,
      child: child,
    );
  }
}
