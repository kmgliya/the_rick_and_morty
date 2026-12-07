import '../../core/utils/url_parser.dart';
import '../../domain/entities/character.dart';

class CharacterModel extends Character {
  const CharacterModel({
    required super.id,
    required super.name,
    required super.status,
    required super.species,
    required super.gender,
    required super.originName,
    required super.locationName,
    required super.image,
    required super.episodeIds,
  });

  factory CharacterModel.fromJson(Map<String, dynamic> json) {
    return CharacterModel(
      id: json['id'] as int,
      name: json['name'] as String? ?? 'Unknown',
      status: json['status'] as String? ?? 'unknown',
      species: json['species'] as String? ?? 'Unknown',
      gender: json['gender'] as String? ?? 'unknown',
      originName:
      (json['origin'] as Map<String, dynamic>?)?['name'] as String? ??
          'Unknown',
      locationName:
      (json['location'] as Map<String, dynamic>?)?['name'] as String? ??
          'Unknown',
      image: json['image'] as String? ?? '',
      episodeIds: extractIds(json['episode'] as List<dynamic>?),
    );
  }
}