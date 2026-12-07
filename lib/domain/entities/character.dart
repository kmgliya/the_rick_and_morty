import 'package:equatable/equatable.dart';

class Character extends Equatable {
  final int id;
  final String name;
  final String status; // 'Alive', 'Dead' или 'unknown'
  final String species;
  final String gender;
  final String originName;
  final String locationName;
  final String image;
  final List<int> episodeIds;

  const Character({
    required this.id,
    required this.name,
    required this.status,
    required this.species,
    required this.gender,
    required this.originName,
    required this.locationName,
    required this.image,
    required this.episodeIds,
  });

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
    episodeIds,
  ];
}