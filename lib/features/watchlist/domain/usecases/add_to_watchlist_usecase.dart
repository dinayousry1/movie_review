import '../../../../core/error/failures.dart';
import '../../../../core/utils/result.dart';
import '../../../auth/domain/repositories/auth_repository.dart';
import '../entities/watchlist_item.dart';
import '../repositories/watchlist_repository.dart';

class AddToWatchlistUseCase {
  const AddToWatchlistUseCase(this._watchlist, this._auth);

  final WatchlistRepository _watchlist;
  final AuthRepository _auth;

  Future<Result<void>> call(WatchlistItem item) async {
    final user = _auth.currentUser;
    if (user == null) return const Err(AuthFailure('Please sign in to use your watchlist.'));
    return _watchlist.add(user.id, item);
  }
}
