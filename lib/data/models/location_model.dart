import '../../core/utils/url_parser.dart';
import '../../domain/entities/location.dart';

class LocationModel extends Location {
  const LocationModel({
    required super.id,
    required super.name,
    required super.type,
    required super.dimension,
    required super.residentIds,
  });

  factory LocationModel.fromJson(Map<String, dynamic> json) {
    return LocationModel(
      id: json['id'] as int,
      name: json['name'] as String? ?? 'Unknown',
      type: json['type'] as String? ?? 'Unknown',
      dimension: json['dimension'] as String? ?? 'Unknown',
      residentIds: extractIds(json['residents'] as List<dynamic>?),
    );
  }
}