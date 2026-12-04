import 'package:equatable/equatable.dart';
import '../../../data/models/character_model.dart';
import '../../../data/models/location_model.dart';

abstract class PortalState extends Equatable {
  const PortalState();

  @override
  List<Object?> get props => [];
}

/// Начальное состояние (пушка заряжена и ждёт выстрела)
class PortalInitialState extends PortalState {
  const PortalInitialState();
}

/// Портал открывается (идёт загрузка локации и жителей)
class PortalOpeningState extends PortalState {
  const PortalOpeningState();
}

/// Портал открыт! Показываем локацию, жителей и историю прыжков
class PortalOpenedState extends PortalState {
  final LocationModel location;
  final List<CharacterModel> residents;
  final List<LocationModel> jumpHistory;

  const PortalOpenedState({
    required this.location,
    required this.residents,
    required this.jumpHistory,
  });

  @override
  List<Object?> get props => [location, residents, jumpHistory];
}

/// Ошибка сети или сбой калибровки
class PortalErrorState extends PortalState {
  final String message;

  const PortalErrorState(this.message);

  @override
  List<Object?> get props => [message];
}
