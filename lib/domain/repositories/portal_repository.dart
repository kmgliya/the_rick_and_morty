import '../entities/character.dart';
import '../entities/character_page.dart';
import '../entities/episode.dart';
import '../entities/location.dart';

class PortalJumpResult {
  final Location location;
  final List<Character> residents;

  const PortalJumpResult({
    required this.location,
    required this.residents,
  });
}

abstract class PortalRepository {
  Future<PortalJumpResult> jumpToRandomLocation();
  Future<List<Episode>> getEpisodesByIds(List<int> episodeIds);
  Future<CharacterPage> searchCharacters({
    String? name,
    String? status,
    int page = 1,
  });
}