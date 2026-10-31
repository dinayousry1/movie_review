import '../../../../core/utils/result.dart';
import '../entities/watchlist_item.dart';

abstract interface class WatchlistRepository {
  Stream<List<WatchlistItem>> watchWatchlist(String userId);

  Future<Result<void>> add(String userId, WatchlistItem item);

  Future<Result<void>> remove(String userId, String movieId);
}
