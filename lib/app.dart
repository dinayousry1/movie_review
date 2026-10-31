import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/di/injection.dart';
import 'core/routing/app_router.dart';
import 'core/routing/app_routes.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/presentation/cubit/auth_cubit.dart';
import 'features/watchlist/presentation/cubit/watchlist_cubit.dart';

class MovieReviewApp extends StatelessWidget {
  const MovieReviewApp({super.key});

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
          title: 'Movie Review App',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.dark,
          darkTheme: AppTheme.dark,
          themeMode: ThemeMode.dark,
          initialRoute: AppRoutes.splash,
          onGenerateRoute: AppRouter.onGenerateRoute,
        ),
      ),
    );
  }
}
