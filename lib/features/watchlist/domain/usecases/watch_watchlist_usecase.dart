import '../../../auth/domain/repositories/auth_repository.dart';
import '../entities/watchlist_item.dart';
import '../repositories/watchlist_repository.dart';

class WatchWatchlistUseCase {
  const WatchWatchlistUseCase(this._watchlist, this._auth);

  final WatchlistRepository _watchlist;
  final AuthRepository _auth;

  Stream<List<WatchlistItem>> call() {
    final user = _auth.currentUser;
    if (user == null) return Stream.value(const []);
    return _watchlist.watchWatchlist(user.id);
  }
}
