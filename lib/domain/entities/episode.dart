import 'package:equatable/equatable.dart';

class Episode extends Equatable {
  final int id;
  final String name;
  final String airDate;
  final String episodeCode; // например, "S01E01"

  const Episode({
    required this.id,
    required this.name,
    required this.airDate,
    required this.episodeCode,
  });

  @override
  List<Object?> get props => [id, name, airDate, episodeCode];
}