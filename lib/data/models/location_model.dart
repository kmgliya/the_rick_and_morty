import 'package:equatable/equatable.dart';

class LocationModel extends Equatable {
  final int id;
  final String name;
  final String type;
  final String dimension;
  final List<String> residents;

  const LocationModel({
    required this.id,
    required this.name,
    required this.type,
    required this.dimension,
    required this.residents,
  });

  factory LocationModel.fromJson(Map<String, dynamic> json) {
    return LocationModel(
      id: json['id'] as int,
      name: json['name'] as String? ?? 'Unknown',
      type: json['type'] as String? ?? 'Unknown',
      dimension: json['dimension'] as String? ?? 'Unknown',
      residents: (json['residents'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList() ??
          [],
    );
  }

  /// Вытаскиваем числовые ID жителей из ссылок (например, ".../character/8" -> 8)
  List<int> get residentIds {
    return residents
        .map((url) => int.tryParse(url.split('/').last))
        .whereType<int>()
        .toList();
  }

  @override
  List<Object?> get props => [id, name, type, dimension, residents];
}
