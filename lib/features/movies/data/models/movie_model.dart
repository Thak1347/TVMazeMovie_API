class MovieModel {
  final int id;
  final String name;
  final ImageModel? image;
  final RatingModel? rating;
  final String? summary;
  final List<String> genres;
  final String? premiered;
  final String? language;
  final int? runtime;

  MovieModel({
    required this.id,
    required this.name,
    this.image,
    this.rating,
    this.summary,
    this.genres = const [],
    this.premiered,
    this.language,
    this.runtime,
  });

  factory MovieModel.fromJson(Map<String, dynamic> json) {
    return MovieModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? 'Unknown',
      image: json['image'] != null ? ImageModel.fromJson(json['image']) : null,
      rating: json['rating'] != null
          ? RatingModel.fromJson(json['rating'])
          : null,
      summary: json['summary'] != null
          ? _cleanHtmlTags(json['summary'])
          : 'No summary available.',
      genres: List<String>.from(json['genres'] ?? []),
      premiered: json['premiered'],
      language: json['language'],
      runtime: json['runtime'],
    );
  }

  static String _cleanHtmlTags(String htmlString) {
    final RegExp exp = RegExp(r'<[^>]*>');
    return htmlString.replaceAll(exp, '').trim();
  }
}

class ImageModel {
  final String? medium;
  final String? original;

  ImageModel({this.medium, this.original});

  factory ImageModel.fromJson(Map<String, dynamic> json) {
    return ImageModel(medium: json['medium'], original: json['original']);
  }
}

class RatingModel {
  final double? average;

  RatingModel({this.average});

  factory RatingModel.fromJson(Map<String, dynamic> json) {
    return RatingModel(average: json['average']?.toDouble());
  }
}

class SearchResponseModel {
  final double? score;
  final MovieModel show;

  SearchResponseModel({this.score, required this.show});

  factory SearchResponseModel.fromJson(Map<String, dynamic> json) {
    return SearchResponseModel(
      score: json['score']?.toDouble(),
      show: MovieModel.fromJson(json['show']),
    );
  }
}
