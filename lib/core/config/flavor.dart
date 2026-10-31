import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/services.dart';

// Prefixes must differ from the enum value names, which would shadow them.
import '../../firebase_options_dev.dart' as dev_firebase;
import '../../firebase_options_prod.dart' as prod_firebase;
import '../../firebase_options_staging.dart' as staging_firebase;

/// Build environment selected with `flutter run --flavor <name>`.
enum Flavor {
  dev(appTitle: 'Movie Review Dev', bannerLabel: 'DEV'),
  staging(appTitle: 'Movie Review Staging', bannerLabel: 'STAGING'),
  prod(appTitle: 'Movie Review App', bannerLabel: null);

  const Flavor({required this.appTitle, required this.bannerLabel});

  final String appTitle;

  /// Shown in a corner banner on non-production builds.
  final String? bannerLabel;

  /// The flavor this build was compiled with. Builds without a flavor
  /// (tests, or platforms without flavor schemes yet) fall back to prod.
  static Flavor get current {
    return Flavor.values.firstWhere(
      (flavor) => flavor.name == appFlavor,
      orElse: () => Flavor.prod,
    );
  }

  FirebaseOptions get firebaseOptions => switch (this) {
        Flavor.dev => dev_firebase.DefaultFirebaseOptions.currentPlatform,
        Flavor.staging => staging_firebase.DefaultFirebaseOptions.currentPlatform,
        Flavor.prod => prod_firebase.DefaultFirebaseOptions.currentPlatform,
      };
}
