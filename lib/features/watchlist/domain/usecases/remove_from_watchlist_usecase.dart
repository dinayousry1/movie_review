import '../../../../core/error/failures.dart';
import '../../../../core/utils/result.dart';
import '../../../auth/domain/repositories/auth_repository.dart';
import '../repositories/watchlist_repository.dart';

class RemoveFromWatchlistUseCase {
  const RemoveFromWatchlistUseCase(this._watchlist, this._auth);

  final WatchlistRepository _watchlist;
  final AuthRepository _auth;

  Future<Result<void>> call(String movieId) async {
    final user = _auth.currentUser;
    if (user == null) return const Err(AuthFailure('Please sign in to use your watchlist.'));
    return _watchlist.remove(user.id, movieId);
  }
}
