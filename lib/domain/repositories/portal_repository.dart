import '../../data/models/character_model.dart';
import '../../data/models/episode_model.dart';
import '../../data/models/location_model.dart';

/// Результат прыжка портальной пушки: сама локация + список её жителей
class PortalJumpResult {
  final LocationModel location;
  final List<CharacterModel> residents;

  const PortalJumpResult({
    required this.location,
    required this.residents,
  });
}

abstract class PortalRepository {
  /// Прыгнуть в случайное измерение и сразу загрузить всех его жителей
  Future<PortalJumpResult> jumpToRandomLocation();

  /// Загрузить список эпизодов для досье персонажа
  Future<List<EpisodeModel>> getEpisodesForCharacter(List<int> episodeIds);
}

