import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/models/location_model.dart';
import '../../../domain/repositories/portal_repository.dart';
import 'portal_event.dart';
import 'portal_state.dart';

class PortalBloc extends Bloc<PortalEvent, PortalState> {
  final PortalRepository repository;
  final List<LocationModel> _history = [];

  PortalBloc({required this.repository}) : super(const PortalInitialState()) {
    on<OpenRandomPortalEvent>(_onOpenRandomPortal);
  }

  Future<void> _onOpenRandomPortal(
      OpenRandomPortalEvent event,
      Emitter<PortalState> emit,
      ) async {
    emit(const PortalOpeningState());
    try {
      final result = await repository.jumpToRandomLocation();

      // Сохраняем локацию в журнал прыжков (в начало списка)
      _history.insert(0, result.location);

      emit(
        PortalOpenedState(
          location: result.location,
          residents: result.residents,
          jumpHistory: List.unmodifiable(_history),
        ),
      );
    } catch (e) {
      emit(
        PortalErrorState(
          'Реальная ошибка:$e ',
        ),
      );
    }
  }
}
