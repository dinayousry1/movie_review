import 'package:flutter_test/flutter_test.dart';
import 'package:movie_review_app/features/movies/domain/entities/cast_member.dart';
import 'package:movie_review_app/features/movies/domain/entities/movie.dart';
import 'package:movie_review_app/features/movies/domain/entities/movie_filter.dart';
import 'package:movie_review_app/features/movies/domain/usecases/extract_genres_usecase.dart';
import 'package:movie_review_app/features/movies/domain/usecases/filter_movies_usecase.dart';
import 'package:movie_review_app/features/reviews/domain/entities/review.dart';
import 'package:movie_review_app/features/reviews/domain/entities/review_stats.dart';

Movie _movie(String id, {required String title, required List<String> genres, double rating = 7, int year = 2000, double popularity = 50, List<CastMember> cast = const []}) {
  return Movie(
    id: id,
    title: title,
    overview: '',
    posterUrl: '',
    genres: genres,
    releaseYear: year,
    durationMinutes: 120,
    rating: rating,
    popularity: popularity,
    cast: cast,
  );
}

Review _review(int rating) {
  return Review(
    id: 'r$rating',
    movieId: 'm',
    movieTitle: 'Movie',
    moviePosterUrl: '',
    userId: 'u$rating',
    userName: 'User',
    rating: rating,
    content: 'A review long enough',
    createdAt: DateTime(2026),
  );
}

void main() {
  final movies = [
    _movie('a', title: 'Alpha', genres: ['Drama'], rating: 8.5, year: 1999, popularity: 10),
    _movie(
      'b',
      title: 'Bravo',
      genres: ['Action', 'Drama'],
      rating: 6,
      year: 2024,
      popularity: 90,
      cast: const [CastMember(name: 'Jane Star', character: 'Hero')],
    ),
    _movie('c', title: 'Charlie', genres: ['Comedy'], rating: 7.2, year: 2010, popularity: 50),
  ];

  group('FilterMoviesUseCase', () {
    const filter = FilterMoviesUseCase();

    test('sorts by popularity by default', () {
      final result = filter(movies, const MovieFilter());
      expect(result.map((m) => m.id), ['b', 'c', 'a']);
    });

    test('filters by genre and sorts by rating', () {
      final result = filter(movies, const MovieFilter(genre: 'Drama', sort: MovieSort.rating));
      expect(result.map((m) => m.id), ['a', 'b']);
    });

    test('searches titles and cast case-insensitively', () {
      expect(filter(movies, const MovieFilter(query: 'char')).single.id, 'c');
      expect(filter(movies, const MovieFilter(query: 'jane')).single.id, 'b');
    });

    test('copyWith can clear the genre', () {
      const withGenre = MovieFilter(genre: 'Drama');
      expect(withGenre.copyWith(genre: () => null).genre, isNull);
      expect(withGenre.copyWith(query: 'x').genre, 'Drama');
    });
  });

  test('ExtractGenresUseCase returns sorted distinct genres', () {
    expect(const ExtractGenresUseCase()(movies), ['Action', 'Comedy', 'Drama']);
  });

  test('ReviewStats computes average and distribution', () {
    final stats = ReviewStats.fromReviews([_review(5), _review(4), _review(5), _review(2)]);
    expect(stats.total, 4);
    expect(stats.average, 4);
    expect(stats.distribution[5], 2);
    expect(stats.shareOf(4), 0.25);
    expect(stats.shareOf(1), 0);
  });

  test('Movie.userRating averages the review aggregates', () {
    const movie = Movie(
      id: 'x',
      title: 'X',
      overview: '',
      posterUrl: '',
      genres: ['Drama'],
      releaseYear: 2020,
      durationMinutes: 90,
      rating: 7,
      popularity: 1,
      reviewsCount: 4,
      userRatingSum: 17,
    );
    expect(movie.userRating, 4.25);
  });
}
