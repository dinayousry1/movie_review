import 'package:flutter/widgets.dart';

import 'app_routes.dart';

extension AppNavigation on BuildContext {
  Future<void> openMovie(String movieId) {
    return Navigator.pushNamed(this, AppRoutes.movieDetails, arguments: movieId);
  }
}
