import '../../domain/entities/episode.dart';

class EpisodeModel extends Episode {
  const EpisodeModel({
    required super.id,
    required super.name,
    required super.airDate,
    required super.episodeCode,
  });

  factory EpisodeModel.fromJson(Map<String, dynamic> json) {
    return EpisodeModel(
      id: json['id'] as int,
      name: json['name'] as String? ?? 'Unknown',
      airDate: json['air_date'] as String? ?? 'Unknown',
      episodeCode: json['episode'] as String? ?? '',
    );
  }
}