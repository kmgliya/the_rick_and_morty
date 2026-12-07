import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/error/failures.dart';
import '../../../domain/entities/location.dart';
import '../../../domain/repositories/portal_repository.dart';
import 'portal_event.dart';
import 'portal_state.dart';

class PortalBloc extends Bloc<PortalEvent, PortalState> {
  final PortalRepository repository;
  final List<Location> _history = [];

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

      // Журнал прыжков (новые в начале)
      _history.insert(0, result.location);

      emit(
        PortalOpenedState(
          location: result.location,
          residents: result.residents,
          jumpHistory: List.unmodifiable(_history),
        ),
      );
    } on Failure catch (failure) {
      emit(PortalErrorState(failure.message));
    } catch (_) {
      emit(const PortalErrorState(
        'Неизвестный сбой портальной пушки. Повторить калибровку.',
      ));
    }
  }
}