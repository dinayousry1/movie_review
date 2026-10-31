import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../../core/constants/firestore_collections.dart';
import '../../../../core/firebase/flavor_firestore.dart';
import '../models/review_model.dart';

abstract interface class ReviewRemoteDataSource {
  Stream<List<ReviewModel>> watchMovieReviews(String movieId);

  Stream<List<ReviewModel>> watchUserReviews(String userId);

  Future<ReviewModel?> getReview(String reviewId);

  Future<void> submitReview(ReviewModel review);

  Future<void> deleteReview(String reviewId);
}

class FirestoreReviewRemoteDataSource implements ReviewRemoteDataSource {
  FirestoreReviewRemoteDataSource(this._firestore);

  final FlavorFirestore _firestore;

  CollectionReference<Map<String, dynamic>> get _reviews =>
      _firestore.collection(FirestoreCollections.reviews);

  DocumentReference<Map<String, dynamic>> _movie(String movieId) =>
      _firestore.collection(FirestoreCollections.movies).doc(movieId);

  // Sorting happens locally so that no composite index is needed.
  @override
  Stream<List<ReviewModel>> watchMovieReviews(String movieId) {
    return _reviews.where('movieId', isEqualTo: movieId).snapshots().map(_toNewestFirst);
  }

  @override
  Stream<List<ReviewModel>> watchUserReviews(String userId) {
    return _reviews.where('userId', isEqualTo: userId).snapshots().map(_toNewestFirst);
  }

  @override
  Future<ReviewModel?> getReview(String reviewId) async {
    final doc = await _reviews.doc(reviewId).get();
    final data = doc.data();
    return data == null ? null : ReviewModel.fromMap(doc.id, data);
  }

  /// Writes the review and keeps the movie's rating aggregates in sync.
  @override
  Future<void> submitReview(ReviewModel review) {
    final reviewRef = _reviews.doc(review.id);
    final movieRef = _movie(review.movieId);

    return _firestore.runTransaction((transaction) async {
      final existing = await transaction.get(reviewRef);
      final previousRating = (existing.data()?['rating'] as num?)?.toInt();

      if (previousRating == null) {
        transaction.set(reviewRef, review.toCreateMap());
        transaction.update(movieRef, {
          'reviewsCount': FieldValue.increment(1),
          'userRatingSum': FieldValue.increment(review.rating),
        });
      } else {
        transaction.update(reviewRef, {
          ...review.toEditableMap(),
          'updatedAt': FieldValue.serverTimestamp(),
        });
        transaction.update(movieRef, {
          'userRatingSum': FieldValue.increment(review.rating - previousRating),
        });
      }
    });
  }

  @override
  Future<void> deleteReview(String reviewId) {
    final reviewRef = _reviews.doc(reviewId);

    return _firestore.runTransaction((transaction) async {
      final existing = await transaction.get(reviewRef);
      final data = existing.data();
      if (data == null) return;

      transaction.delete(reviewRef);
      transaction.update(_movie(data['movieId'] as String), {
        'reviewsCount': FieldValue.increment(-1),
        'userRatingSum': FieldValue.increment(-((data['rating'] as num?) ?? 0)),
      });
    });
  }

  List<ReviewModel> _toNewestFirst(QuerySnapshot<Map<String, dynamic>> snapshot) {
    return snapshot.docs.map((doc) => ReviewModel.fromMap(doc.id, doc.data())).toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }
}
