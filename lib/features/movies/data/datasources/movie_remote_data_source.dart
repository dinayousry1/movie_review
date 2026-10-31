import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../../core/constants/firestore_collections.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/firebase/flavor_firestore.dart';
import '../models/movie_model.dart';
import '../seed/movie_seed_data.dart';

abstract interface class MovieRemoteDataSource {
  Future<void> seedIfEmpty();

  Future<List<MovieModel>> getTrending();

  Future<List<MovieModel>> getPopular({int limit = 10});

  Future<List<MovieModel>> getAll();

  Stream<MovieModel> watchMovie(String id);
}

class FirestoreMovieRemoteDataSource implements MovieRemoteDataSource {
  FirestoreMovieRemoteDataSource(this._firestore);

  final FlavorFirestore _firestore;

  CollectionReference<Map<String, dynamic>> get _movies =>
      _firestore.collection(FirestoreCollections.movies);

  @override
  Future<void> seedIfEmpty() async {
    final existing = await _movies.limit(1).get();
    if (existing.docs.isNotEmpty) return;

    final batch = _firestore.batch();
    for (final movie in MovieSeedData.movies) {
      batch.set(_movies.doc(movie.id), movie.toMap());
    }
    await batch.commit();
  }

  @override
  Future<List<MovieModel>> getTrending() async {
    // Sorted locally to avoid needing a composite index.
    final snapshot = await _movies.where('isTrending', isEqualTo: true).get();
    return _toModels(snapshot)..sort((a, b) => b.popularity.compareTo(a.popularity));
  }

  @override
  Future<List<MovieModel>> getPopular({int limit = 10}) async {
    final snapshot = await _movies.orderBy('popularity', descending: true).limit(limit).get();
    return _toModels(snapshot);
  }

  @override
  Future<List<MovieModel>> getAll() async => _toModels(await _movies.get());

  @override
  Stream<MovieModel> watchMovie(String id) {
    return _movies.doc(id).snapshots().map((doc) {
      final data = doc.data();
      if (data == null) throw const NotFoundException('This movie no longer exists.');
      return MovieModel.fromMap(doc.id, data);
    });
  }

  List<MovieModel> _toModels(QuerySnapshot<Map<String, dynamic>> snapshot) {
    return snapshot.docs.map((doc) => MovieModel.fromMap(doc.id, doc.data())).toList();
  }
}
