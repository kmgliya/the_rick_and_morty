import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/error/failures.dart';
import '../../../domain/repositories/portal_repository.dart';
import 'dossier_event.dart';
import 'dossier_state.dart';

class DossierBloc extends Bloc<DossierEvent, DossierState> {
  final PortalRepository repository;

  DossierBloc({required this.repository}) : super(const DossierInitialState()) {
    on<LoadDossierEpisodesEvent>(_onLoadEpisodes);
  }

  Future<void> _onLoadEpisodes(
      LoadDossierEpisodesEvent event,
      Emitter<DossierState> emit,
      ) async {
    emit(const DossierLoadingState());
    try {
      final episodes = await repository.getEpisodesByIds(event.episodeIds);
      emit(DossierLoadedState(episodes));
    } on Failure catch (failure) {
      emit(DossierErrorState(failure.message));
    } catch (_) {
      emit(const DossierErrorState('Не удалось загрузить хронологию.'));
    }
  }
}