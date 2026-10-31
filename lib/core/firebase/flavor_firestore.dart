import 'package:cloud_firestore/cloud_firestore.dart';

import '../config/flavor.dart';
import '../constants/firestore_collections.dart';

/// Firestore access scoped to the running flavor.
///
/// All flavors share one database, so each keeps its data under
/// `environments/{flavor}` and never reads or writes another flavor's documents.
class FlavorFirestore {
  FlavorFirestore(this._firestore, Flavor flavor)
      : _root = _firestore.collection(FirestoreCollections.environments).doc(flavor.name);

  final FirebaseFirestore _firestore;
  final DocumentReference<Map<String, dynamic>> _root;

  /// A top-level collection of the current flavor, e.g. `environments/dev/movies`.
  CollectionReference<Map<String, dynamic>> collection(String name) => _root.collection(name);

  WriteBatch batch() => _firestore.batch();

  Future<T> runTransaction<T>(TransactionHandler<T> handler) => _firestore.runTransaction(handler);
}
