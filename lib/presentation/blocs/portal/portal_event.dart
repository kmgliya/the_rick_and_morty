import 'package:equatable/equatable.dart';

abstract class PortalEvent extends Equatable {
  const PortalEvent();

  @override
  List<Object?> get props => [];
}

/// Событие нажатия на кнопку «Открыть портал»
class OpenRandomPortalEvent extends PortalEvent {
  const OpenRandomPortalEvent();
}
