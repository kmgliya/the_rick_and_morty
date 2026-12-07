import 'package:equatable/equatable.dart';

abstract class DossierEvent extends Equatable {
  const DossierEvent();

  @override
  List<Object?> get props => [];
}

/// Загрузить эпизоды персонажа
class LoadDossierEpisodesEvent extends DossierEvent {
  final List<int> episodeIds;

  const LoadDossierEpisodesEvent(this.episodeIds);

  @override
  List<Object?> get props => [episodeIds];
}