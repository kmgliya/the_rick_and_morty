import '../entities/character.dart';
import '../entities/character_page.dart';
import '../entities/episode.dart';
import '../entities/location.dart';

/// Результат прыжка портальной пушки: локация + её жители
class PortalJumpResult {
  final Location location;
  final List<Character> residents;

  const PortalJumpResult({
    required this.location,
    required this.residents,
  });
}

abstract class PortalRepository {
  /// Прыгнуть в случайное измерение и загрузить всех его жителей
  Future<PortalJumpResult> jumpToRandomLocation();

  /// Загрузить эпизоды для досье персонажа
  Future<List<Episode>> getEpisodesByIds(List<int> episodeIds);

  /// Поиск двойников по имени и статусу (с постраничной загрузкой)
  Future<CharacterPage> searchCharacters({
    String? name,
    String? status,
    int page = 1,
  });
}