import '../../domain/entities/movie.dart';
import 'cast_member_model.dart';

class MovieModel extends Movie {
  const MovieModel({
    required super.id,
    required super.title,
    required super.overview,
    required super.posterUrl,
    required super.genres,
    required super.releaseYear,
    required super.durationMinutes,
    required super.rating,
    required super.popularity,
    super.backdropUrl,
    super.isTrending,
    List<CastMemberModel> super.cast = const [],
    super.reviewsCount,
    super.userRatingSum,
  });

  factory MovieModel.fromMap(String id, Map<String, dynamic> map) {
    return MovieModel(
      id: id,
      title: map['title'] as String? ?? '',
      overview: map['overview'] as String? ?? '',
      posterUrl: map['posterUrl'] as String? ?? '',
      backdropUrl: map['backdropUrl'] as String? ?? '',
      genres: List<String>.from(map['genres'] as List? ?? const []),
      releaseYear: (map['releaseYear'] as num?)?.toInt() ?? 0,
      durationMinutes: (map['durationMinutes'] as num?)?.toInt() ?? 0,
      rating: (map['rating'] as num?)?.toDouble() ?? 0,
      popularity: (map['popularity'] as num?)?.toDouble() ?? 0,
      isTrending: map['isTrending'] as bool? ?? false,
      cast: (map['cast'] as List? ?? const [])
          .map((item) => CastMemberModel.fromMap(Map<String, dynamic>.from(item as Map)))
          .toList(),
      reviewsCount: (map['reviewsCount'] as num?)?.toInt() ?? 0,
      userRatingSum: (map['userRatingSum'] as num?)?.toDouble() ?? 0,
    );
  }

  Map<String, dynamic> toMap() => {
        'title': title,
        'overview': overview,
        'posterUrl': posterUrl,
        'backdropUrl': backdropUrl,
        'genres': genres,
        'releaseYear': releaseYear,
        'durationMinutes': durationMinutes,
        'rating': rating,
        'popularity': popularity,
        'isTrending': isTrending,
        'cast': cast.whereType<CastMemberModel>().map((member) => member.toMap()).toList(),
        'reviewsCount': reviewsCount,
        'userRatingSum': userRatingSum,
      };
}
