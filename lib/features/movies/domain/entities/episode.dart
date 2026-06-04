class Episode {
  final int id;
  final String name;
  final int? season;
  final int? number;
  final String summary;
  final String? airdate;

  Episode({
    required this.id,
    required this.name,
    this.season,
    this.number,
    required this.summary,
    this.airdate,
  });
}
