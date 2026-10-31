/// The movie a reviews screen is about; passed as a route argument.
class ReviewTarget {
  const ReviewTarget({required this.movieId, required this.movieTitle, required this.posterUrl});

  final String movieId;
  final String movieTitle;
  final String posterUrl;
}
