import 'dart:math';
import 'package:dio/dio.dart';
import '../../core/constants/api_constants.dart';
import '../../core/error/failures.dart';
import '../../domain/entities/character_page.dart';
import '../../domain/entities/episode.dart';
import '../../domain/repositories/portal_repository.dart';
import '../datasources/rick_morty_remote_ds.dart';

class PortalRepositoryImpl implements PortalRepository {
  final RickMortyRemoteDataSource remoteDataSource;
  final Random _random = Random();

  PortalRepositoryImpl({required this.remoteDataSource});

  @override
  Future<PortalJumpResult> jumpToRandomLocation() async {
    try {
      final randomId = _random.nextInt(ApiConstants.totalLocations) + 1;
      final location = await remoteDataSource.getLocationById(randomId);
      final residents = await remoteDataSource.getCharactersByIds(
        location.residentIds,
      );
      return PortalJumpResult(location: location, residents: residents);
    } catch (e) {
      throw _mapError(e);
    }
  }

  @override
  Future<List<Episode>> getEpisodesByIds(List<int> episodeIds) async {
    try {
      final episodes = await remoteDataSource.getEpisodesByIds(episodeIds);
      episodes.sort((a, b) => a.id.compareTo(b.id));
      return episodes;
    } catch (e) {
      throw _mapError(e);
    }
  }

  @override
  Future<CharacterPage> searchCharacters({
    String? name,
    String? status,
    int page = 1,
  }) async {
    try {
      return await remoteDataSource.searchCharacters(
        page: page,
        name: name,
        status: status,
      );
    } on DioException catch (e) {
      // 404 здесь означает «никого не нашли», а не ошибку
      if (e.response?.statusCode == 404) return CharacterPage.empty;
      throw _mapError(e);
    } catch (e) {
      throw _mapError(e);
    }
  }

  /// Превращаем технические ошибки Dio в понятные Failure
  Failure _mapError(Object error) {
    if (error is Failure) return error;
    if (error is DioException) {
      switch (error.type) {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.sendTimeout:
        case DioExceptionType.receiveTimeout:
        case DioExceptionType.connectionError:
          return const NetworkFailure();
        case DioExceptionType.badResponse:
          return error.response?.statusCode == 404
              ? const NotFoundFailure()
              : const ServerFailure();
        default:
          return const ServerFailure();
      }
    }
    return const UnknownFailure();
  }
}