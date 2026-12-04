import 'package:equatable/equatable.dart';

class EpisodeModel extends Equatable {
  final int id;
  final String name;
  final String airDate;
  final String episodeCode; // Например, "S01E01"

  const EpisodeModel({
    required this.id,
    required this.name,
    required this.airDate,
    required this.episodeCode,
  });

  factory EpisodeModel.fromJson(Map<String, dynamic> json) {
    return EpisodeModel(
      id: json['id'] as int,
      name: json['name'] as String? ?? 'Unknown',
      airDate: json['air_date'] as String? ?? 'Unknown',
      episodeCode: json['episode'] as String? ?? '',
    );
  }

  @override
  List<Object?> get props => [id, name, airDate, episodeCode];
}
