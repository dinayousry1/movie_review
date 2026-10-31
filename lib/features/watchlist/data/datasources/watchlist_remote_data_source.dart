import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../../core/constants/firestore_collections.dart';
import '../../../../core/firebase/flavor_firestore.dart';
import '../models/watchlist_item_model.dart';

abstract interface class WatchlistRemoteDataSource {
  Stream<List<WatchlistItemModel>> watchWatchlist(String userId);

  Future<void> add(String userId, WatchlistItemModel item);

  Future<void> remove(String userId, String movieId);
}

class FirestoreWatchlistRemoteDataSource implements WatchlistRemoteDataSource {
  FirestoreWatchlistRemoteDataSource(this._firestore);

  final FlavorFirestore _firestore;

  CollectionReference<Map<String, dynamic>> _watchlist(String userId) => _firestore
      .collection(FirestoreCollections.users)
      .doc(userId)
      .collection(FirestoreCollections.watchlist);

  @override
  Stream<List<WatchlistItemModel>> watchWatchlist(String userId) {
    return _watchlist(userId).snapshots().map(
          (snapshot) => snapshot.docs
              .map((doc) => WatchlistItemModel.fromMap(doc.id, doc.data()))
              .toList()
            ..sort((a, b) => b.addedAt.compareTo(a.addedAt)),
        );
  }

  @override
  Future<void> add(String userId, WatchlistItemModel item) {
    return _watchlist(userId).doc(item.movieId).set(item.toMap());
  }

  @override
  Future<void> remove(String userId, String movieId) {
    return _watchlist(userId).doc(movieId).delete();
  }
}
