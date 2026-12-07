import 'package:equatable/equatable.dart';

/// Базовая ошибка приложения. Её понимают BLoC и UI, а Dio они не знают.
abstract class Failure extends Equatable implements Exception {
  final String message;
  const Failure(this.message);

  @override
  List<Object?> get props => [message];
}

class NetworkFailure extends Failure {
  const NetworkFailure()
      : super('Связь с Цитаделью потеряна. Повторить калибровку.');
}

class NotFoundFailure extends Failure {
  const NotFoundFailure()
      : super('Измерение не найдено. Попробуйте другой прыжок.');
}

class ServerFailure extends Failure {
  const ServerFailure()
      : super('Портал нестабилен: сервер не отвечает. Повторить калибровку.');
}

class UnknownFailure extends Failure {
  const UnknownFailure()
      : super('Неизвестный сбой портальной пушки. Повторить калибровку.');
}