import 'package:equatable/equatable.dart';
import '../../../domain/entities/episode.dart';

abstract class DossierState extends Equatable {
  const DossierState();

  @override
  List<Object?> get props => [];
}

class DossierInitialState extends DossierState {
  const DossierInitialState();
}

class DossierLoadingState extends DossierState {
  const DossierLoadingState();
}

class DossierLoadedState extends DossierState {
  final List<Episode> episodes;

  const DossierLoadedState(this.episodes);

  @override
  List<Object?> get props => [episodes];
}

class DossierErrorState extends DossierState {
  final String message;

  const DossierErrorState(this.message);

  @override
  List<Object?> get props => [message];
}