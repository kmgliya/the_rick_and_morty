import 'package:equatable/equatable.dart';
import '../../../domain/entities/character.dart';
import '../../../domain/entities/location.dart';

abstract class PortalState extends Equatable {
  const PortalState();

  @override
  List<Object?> get props => [];
}

/// Пушка заряжена и ждёт выстрела
class PortalInitialState extends PortalState {
  const PortalInitialState();
}

/// Портал открывается (идёт загрузка)
class PortalOpeningState extends PortalState {
  const PortalOpeningState();
}

/// Портал открыт: локация, жители и история прыжков
class PortalOpenedState extends PortalState {
  final Location location;
  final List<Character> residents;
  final List<Location> jumpHistory;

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