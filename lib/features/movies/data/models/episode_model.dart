class EpisodeModel {
  final int id;
  final String name;
  final int? season;
  final int? number;
  final String summary;
  final String? airdate;

  EpisodeModel({
    required this.id,
    required this.name,
    this.season,
    this.number,
    required this.summary,
    this.airdate,
  });

  factory EpisodeModel.fromJson(Map<String, dynamic> json) {
    return EpisodeModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? 'Untitled',
      season: json['season'] != null ? json['season'] as int : null,
      number: json['number'] != null ? json['number'] as int : null,
      airdate: json['airdate'] as String?,
      summary: json['summary'] != null
          ? json['summary'].toString().replaceAll(RegExp(r'<[^>]*>'), '').trim()
          : 'No summary available.',
    );
  }
}
