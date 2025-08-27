class Movie {
  final String id;
  final String title;
  final String description;
  final String posterUrl;
  final String genre;
  final int durationMinutes;
  final double rating;
  final DateTime releaseDate;
  final List<String> languages;

  const Movie({
    required this.id,
    required this.title,
    required this.description,
    required this.posterUrl,
    required this.genre,
    required this.durationMinutes,
    required this.rating,
    required this.releaseDate,
    required this.languages,
  });
}


