class CastModel {
  final int id;
  final String name;
  final String? imageUrl;
  final String? characterName;

  CastModel({
    required this.id,
    required this.name,
    this.imageUrl,
    this.characterName,
  });

  factory CastModel.fromJson(Map<String, dynamic> json) {
    final person = json['person'] as Map<String, dynamic>?;
    final character = json['character'] as Map<String, dynamic>?;
    return CastModel(
      id: person?['id'] ?? 0,
      name: person?['name'] ?? 'Unknown',
      imageUrl: person?['image'] != null
          ? person!['image']['medium'] as String?
          : null,
      characterName: character?['name'] as String?,
    );
  }
}
