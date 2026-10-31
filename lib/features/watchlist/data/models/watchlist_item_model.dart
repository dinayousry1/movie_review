import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/entities/watchlist_item.dart';

class WatchlistItemModel extends WatchlistItem {
  const WatchlistItemModel({
    required super.movieId,
    required super.title,
    required super.posterUrl,
    required super.rating,
    required super.releaseYear,
    required super.genres,
    required super.addedAt,
  });

  factory WatchlistItemModel.fromEntity(WatchlistItem item) {
    return WatchlistItemModel(
      movieId: item.movieId,
      title: item.title,
      posterUrl: item.posterUrl,
      rating: item.rating,
      releaseYear: item.releaseYear,
      genres: item.genres,
      addedAt: item.addedAt,
    );
  }

  factory WatchlistItemModel.fromMap(String movieId, Map<String, dynamic> map) {
    return WatchlistItemModel(
      movieId: movieId,
      title: map['title'] as String? ?? '',
      posterUrl: map['posterUrl'] as String? ?? '',
      rating: (map['rating'] as num?)?.toDouble() ?? 0,
      releaseYear: (map['releaseYear'] as num?)?.toInt() ?? 0,
      genres: List<String>.from(map['genres'] as List? ?? const []),
      addedAt: (map['addedAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() => {
        'title': title,
        'posterUrl': posterUrl,
        'rating': rating,
        'releaseYear': releaseYear,
        'genres': genres,
        'addedAt': FieldValue.serverTimestamp(),
      };
}
