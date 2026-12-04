import 'package:equatable/equatable.dart';

class CharacterModel extends Equatable {
  final int id;
  final String name;
  final String status; // 'Alive', 'Dead' или 'unknown'
  final String species;
  final String gender;
  final String originName;
  final String locationName;
  final String image;
  final List<String> episodes;

  const CharacterModel({
    required this.id,
    required this.name,
    required this.status,
    required this.species,
    required this.gender,
    required this.originName,
    required this.locationName,
    required this.image,
    required this.episodes,
  });

  factory CharacterModel.fromJson(Map<String, dynamic> json) {
    return CharacterModel(
      id: json['id'] as int,
      name: json['name'] as String? ?? 'Unknown',
      status: json['status'] as String? ?? 'unknown',
      species: json['species'] as String? ?? 'Unknown',
      gender: json['gender'] as String? ?? 'unknown',
      originName: (json['origin'] as Map<String, dynamic>?)?['name'] as String? ?? 'Unknown',
      locationName: (json['location'] as Map<String, dynamic>?)?['name'] as String? ?? 'Unknown',
      image: json['image'] as String? ?? '',
      episodes: (json['episode'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList() ??
          [],
    );
  }

  /// Вытаскиваем ID серий из ссылок (например, ".../episode/28" -> 28)
  List<int> get episodeIds {
    return episodes
        .map((url) => int.tryParse(url.split('/').last))
        .whereType<int>()
        .toList();
  }

  @override
  List<Object?> get props => [
    id,
    name,
    status,
    species,
    gender,
    originName,
    locationName,
    image,
    episodes,
  ];
}
