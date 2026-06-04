class Movie {
  final int id;
  final String name;
  final String? imageUrl;
  final double rating;
  final String summary;
  final List<String> genres;
  final String? premiered;
  final String? language;
  final int? runtime;

  Movie({
    required this.id,
    required this.name,
    this.imageUrl,
    required this.rating,
    required this.summary,
    this.genres = const [],
    this.premiered,
    this.language,
    this.runtime,
  });
}
