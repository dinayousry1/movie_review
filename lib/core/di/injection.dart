import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/auth/data/datasources/auth_remote_data_source.dart';
import '../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/domain/usecases/get_current_user_usecase.dart';
import '../../features/auth/domain/usecases/login_usecase.dart';
import '../../features/auth/domain/usecases/logout_usecase.dart';
import '../../features/auth/domain/usecases/register_usecase.dart';
import '../../features/auth/domain/usecases/reset_password_usecase.dart';
import '../../features/auth/domain/usecases/watch_auth_state_usecase.dart';
import '../../features/auth/presentation/cubit/auth_cubit.dart';
import '../../features/auth/presentation/cubit/login_cubit.dart';
import '../../features/auth/presentation/cubit/register_cubit.dart';
import '../../features/movies/data/datasources/movie_remote_data_source.dart';
import '../../features/movies/data/repositories/movie_repository_impl.dart';
import '../../features/movies/domain/repositories/movie_repository.dart';
import '../../features/movies/domain/usecases/extract_genres_usecase.dart';
import '../../features/movies/domain/usecases/filter_movies_usecase.dart';
import '../../features/movies/domain/usecases/get_all_movies_usecase.dart';
import '../../features/movies/domain/usecases/get_popular_movies_usecase.dart';
import '../../features/movies/domain/usecases/get_trending_movies_usecase.dart';
import '../../features/movies/domain/usecases/seed_catalog_usecase.dart';
import '../../features/movies/domain/usecases/watch_movie_usecase.dart';
import '../../features/movies/presentation/cubit/explore_cubit.dart';
import '../../features/movies/presentation/cubit/home_cubit.dart';
import '../../features/movies/presentation/cubit/movie_details_cubit.dart';
import '../../features/onboarding/data/datasources/onboarding_local_data_source.dart';
import '../../features/onboarding/data/repositories/onboarding_repository_impl.dart';
import '../../features/onboarding/domain/repositories/onboarding_repository.dart';
import '../../features/onboarding/domain/usecases/complete_onboarding_usecase.dart';
import '../../features/onboarding/domain/usecases/is_onboarding_completed_usecase.dart';
import '../../features/onboarding/presentation/cubit/onboarding_cubit.dart';
import '../../features/profile/presentation/cubit/profile_cubit.dart';
import '../../features/reviews/data/datasources/review_remote_data_source.dart';
import '../../features/reviews/data/repositories/review_repository_impl.dart';
import '../../features/reviews/domain/repositories/review_repository.dart';
import '../../features/reviews/domain/usecases/delete_review_usecase.dart';
import '../../features/reviews/domain/usecases/get_my_review_usecase.dart';
import '../../features/reviews/domain/usecases/submit_review_usecase.dart';
import '../../features/reviews/domain/usecases/watch_movie_reviews_usecase.dart';
import '../../features/reviews/domain/usecases/watch_my_reviews_usecase.dart';
import '../../features/reviews/presentation/cubit/movie_reviews_cubit.dart';
import '../../features/reviews/presentation/cubit/write_review_cubit.dart';
import '../../features/splash/presentation/cubit/splash_cubit.dart';
import '../../features/watchlist/data/datasources/watchlist_remote_data_source.dart';
import '../../features/watchlist/data/repositories/watchlist_repository_impl.dart';
import '../../features/watchlist/domain/repositories/watchlist_repository.dart';
import '../../features/watchlist/domain/usecases/add_to_watchlist_usecase.dart';
import '../../features/watchlist/domain/usecases/remove_from_watchlist_usecase.dart';
import '../../features/watchlist/domain/usecases/watch_watchlist_usecase.dart';
import '../../features/watchlist/presentation/cubit/watchlist_cubit.dart';
import '../config/flavor.dart';
import '../firebase/flavor_firestore.dart';

/// Service locator used to build cubits and their dependencies.
final sl = GetIt.instance;

Future<void> configureDependencies(Flavor flavor) async {
  final preferences = await SharedPreferences.getInstance();

  sl
    ..registerSingleton<Flavor>(flavor)
    ..registerSingleton<SharedPreferences>(preferences)
    ..registerLazySingleton<FirebaseAuth>(() => FirebaseAuth.instance)
    ..registerLazySingleton<FlavorFirestore>(
      () => FlavorFirestore(FirebaseFirestore.instance, flavor),
    );

  _registerOnboarding();
  _registerAuth();
  _registerMovies();
  _registerReviews();
  _registerWatchlist();

  sl
    ..registerFactory(() => SplashCubit(sl(), sl()))
    ..registerFactory(() => ProfileCubit(sl(), sl()));
}

void _registerOnboarding() {
  sl
    ..registerLazySingleton<OnboardingLocalDataSource>(() => OnboardingLocalDataSourceImpl(sl()))
    ..registerLazySingleton<OnboardingRepository>(() => OnboardingRepositoryImpl(sl()))
    ..registerLazySingleton(() => IsOnboardingCompletedUseCase(sl()))
    ..registerLazySingleton(() => CompleteOnboardingUseCase(sl()))
    ..registerFactory(() => OnboardingCubit(sl()));
}

void _registerAuth() {
  sl
    ..registerLazySingleton<AuthRemoteDataSource>(() => FirebaseAuthRemoteDataSource(sl(), sl()))
    ..registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(sl()))
    ..registerLazySingleton(() => LoginUseCase(sl()))
    ..registerLazySingleton(() => RegisterUseCase(sl()))
    ..registerLazySingleton(() => LogoutUseCase(sl()))
    ..registerLazySingleton(() => ResetPasswordUseCase(sl()))
    ..registerLazySingleton(() => GetCurrentUserUseCase(sl()))
    ..registerLazySingleton(() => WatchAuthStateUseCase(sl()))
    ..registerFactory(() => AuthCubit(sl(), sl()))
    ..registerFactory(() => LoginCubit(sl(), sl()))
    ..registerFactory(() => RegisterCubit(sl()));
}

void _registerMovies() {
  sl
    ..registerLazySingleton<MovieRemoteDataSource>(() => FirestoreMovieRemoteDataSource(sl()))
    ..registerLazySingleton<MovieRepository>(() => MovieRepositoryImpl(sl()))
    ..registerLazySingleton(() => SeedCatalogUseCase(sl()))
    ..registerLazySingleton(() => GetTrendingMoviesUseCase(sl()))
    ..registerLazySingleton(() => GetPopularMoviesUseCase(sl()))
    ..registerLazySingleton(() => GetAllMoviesUseCase(sl()))
    ..registerLazySingleton(() => WatchMovieUseCase(sl()))
    ..registerLazySingleton(() => const FilterMoviesUseCase())
    ..registerLazySingleton(() => const ExtractGenresUseCase())
    ..registerFactory(() => HomeCubit(sl(), sl(), sl()))
    ..registerFactory(() => ExploreCubit(sl(), sl(), sl()))
    ..registerFactory(() => MovieDetailsCubit(sl()));
}

void _registerReviews() {
  sl
    ..registerLazySingleton<ReviewRemoteDataSource>(() => FirestoreReviewRemoteDataSource(sl()))
    ..registerLazySingleton<ReviewRepository>(() => ReviewRepositoryImpl(sl()))
    ..registerLazySingleton(() => WatchMovieReviewsUseCase(sl()))
    ..registerLazySingleton(() => WatchMyReviewsUseCase(sl(), sl()))
    ..registerLazySingleton(() => GetMyReviewUseCase(sl(), sl()))
    ..registerLazySingleton(() => SubmitReviewUseCase(sl(), sl()))
    ..registerLazySingleton(() => DeleteReviewUseCase(sl()))
    ..registerFactory(() => MovieReviewsCubit(sl(), sl()))
    ..registerFactory(() => WriteReviewCubit(sl(), sl()));
}

void _registerWatchlist() {
  sl
    ..registerLazySingleton<WatchlistRemoteDataSource>(
      () => FirestoreWatchlistRemoteDataSource(sl()),
    )
    ..registerLazySingleton<WatchlistRepository>(() => WatchlistRepositoryImpl(sl()))
    ..registerLazySingleton(() => WatchWatchlistUseCase(sl(), sl()))
    ..registerLazySingleton(() => AddToWatchlistUseCase(sl(), sl()))
    ..registerLazySingleton(() => RemoveFromWatchlistUseCase(sl(), sl()))
    ..registerFactory(() => WatchlistCubit(sl(), sl(), sl()));
}
