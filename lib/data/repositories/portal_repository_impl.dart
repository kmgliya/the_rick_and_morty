import 'dart:math';
import '../../core/constants/api_constants.dart';
import '../../domain/repositories/portal_repository.dart';
import '../datasources/rick_morty_remote_ds.dart';
import '../models/episode_model.dart';

class PortalRepositoryImpl implements PortalRepository {
  final RickMortyRemoteDataSource remoteDataSource;
  final Random _random = Random();

  PortalRepositoryImpl({required this.remoteDataSource});

  @override
  Future<PortalJumpResult> jumpToRandomLocation() async {
    // 1. Генерируем случайный ID локации от 1 до 126
    final randomId = _random.nextInt(ApiConstants.totalLocations) + 1;

    // 2. Загружаем локацию
    final location = await remoteDataSource.getLocationById(randomId);

    // 3. Достаём ID жителей и загружаем их одним запросом
    final residents = await remoteDataSource.getCharactersByIds(
      location.residentIds,
    );

    return PortalJumpResult(
      location: location,
      residents: residents,
    );
  }

  @override
  Future<List<EpisodeModel>> getEpisodesForCharacter(List<int> episodeIds) async {
    return await remoteDataSource.getEpisodesByIds(episodeIds);
  }
}
