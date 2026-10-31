import '../../../../core/utils/result.dart';
import '../../domain/entities/watchlist_item.dart';
import '../../domain/repositories/watchlist_repository.dart';
import '../datasources/watchlist_remote_data_source.dart';
import '../models/watchlist_item_model.dart';

class WatchlistRepositoryImpl implements WatchlistRepository {
  const WatchlistRepositoryImpl(this._remote);

  final WatchlistRemoteDataSource _remote;

  @override
  Stream<List<WatchlistItem>> watchWatchlist(String userId) {
    return guardStream(_remote.watchWatchlist(userId));
  }

  @override
  Future<Result<void>> add(String userId, WatchlistItem item) {
    return guard(() => _remote.add(userId, WatchlistItemModel.fromEntity(item)));
  }

  @override
  Future<Result<void>> remove(String userId, String movieId) {
    return guard(() => _remote.remove(userId, movieId));
  }
}
