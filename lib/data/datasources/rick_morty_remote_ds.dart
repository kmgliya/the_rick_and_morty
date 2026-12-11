import 'package:dio/dio.dart';
import '../../core/constants/api_constants.dart';
import '../models/character_model.dart';
import '../models/episode_model.dart';
import '../models/location_model.dart';
import '../../domain/entities/character_page.dart';

class RickMortyRemoteDataSource {
  final Dio _dio;

  RickMortyRemoteDataSource({Dio? dio})
      : _dio = dio ??
      Dio(
        BaseOptions(
          baseUrl: ApiConstants.baseUrl,
          connectTimeout: const Duration(seconds: 10),
          receiveTimeout: const Duration(seconds: 10),
        ),
      );

  Future<LocationModel> getLocationById(int id) async {
    final response = await _dio.get('${ApiConstants.locationEndpoint}/$id');
    return LocationModel.fromJson(response.data as Map<String, dynamic>);
  }

  Future<List<CharacterModel>> getCharactersByIds(List<int> ids) async {
    if (ids.isEmpty) return [];
    final response = await _dio.get(
      '${ApiConstants.characterEndpoint}/${ids.join(',')}',
    );

    final List<dynamic> list =
    response.data is List ? response.data : [response.data];
    return list
        .map((json) => CharacterModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  Future<List<EpisodeModel>> getEpisodesByIds(List<int> ids) async {
    if (ids.isEmpty) return [];
    final response = await _dio.get(
      '${ApiConstants.episodeEndpoint}/${ids.join(',')}',
    );
    final List<dynamic> list =
    response.data is List ? response.data : [response.data];
    return list
        .map((json) => EpisodeModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  Future<CharacterPage> searchCharacters({
    int page = 1,
    String? name,
    String? status,
  }) async {
    final response = await _dio.get(
      ApiConstants.characterEndpoint,
      queryParameters: {
        'page': page,
        if (name != null && name.isNotEmpty) 'name': name,
        if (status != null && status.isNotEmpty) 'status': status,
      },
    );
    final data = response.data as Map<String, dynamic>;
    final info = data['info'] as Map<String, dynamic>;
    final results = (data['results'] as List<dynamic>)
        .map((json) => CharacterModel.fromJson(json as Map<String, dynamic>))
        .toList();

    return CharacterPage(
      characters: results,
      count: info['count'] as int? ?? results.length,
      pages: info['pages'] as int? ?? 1,
    );
  }
}
