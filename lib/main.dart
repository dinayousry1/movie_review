import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'app.dart';
import 'core/config/flavor.dart';
import 'core/di/injection.dart';
import 'core/theme/app_colors.dart';

/// Single entry point for every flavor: `flutter run --flavor dev|staging|prod`.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final flavor = Flavor.current;

  try {
    await Firebase.initializeApp(options: flavor.firebaseOptions);
  } catch (error) {
    runApp(_FirebaseSetupErrorApp(error: error));
    return;
  }

  await configureDependencies(flavor);
  runApp(MovieReviewApp(flavor: flavor));
}

/// Shown instead of the app when Firebase has not been configured.
class _FirebaseSetupErrorApp extends StatelessWidget {
  const _FirebaseSetupErrorApp({required this.error});

  final Object error;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: AppColors.background,
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.local_fire_department_rounded, color: AppColors.primary, size: 64),
                const SizedBox(height: 20),
                const Text(
                  'Firebase setup required',
                  style: TextStyle(color: AppColors.text, fontSize: 22, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 12),
                Text(
                  '$error',
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: AppColors.textSecondary, height: 1.5),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
