import 'package:equatable/equatable.dart';

abstract class ScannerEvent extends Equatable {
  const ScannerEvent();

  @override
  List<Object?> get props => [];
}

/// Новый поиск (изменилось имя или статус)
class ScannerSearchEvent extends ScannerEvent {
  final String name;
  final String? status; // null = любой статус

  const ScannerSearchEvent({required this.name, this.status});

  @override
  List<Object?> get props => [name, status];
}

/// Подгрузить следующую страницу
class ScannerLoadMoreEvent extends ScannerEvent {
  const ScannerLoadMoreEvent();
}