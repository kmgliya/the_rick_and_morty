import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/error/failures.dart';
import '../../../domain/repositories/portal_repository.dart';
import 'scanner_event.dart';
import 'scanner_state.dart';

class ScannerBloc extends Bloc<ScannerEvent, ScannerState> {
  final PortalRepository repository;

  // Текущий запрос, нужен для подгрузки следующих страниц
  String _name = '';
  String? _status;
  int _page = 1;

  // Номер запроса: если пока грузились данные, пользователь начал новый поиск,
  // то результат старого запроса просто игнорируем
  int _requestId = 0;

  ScannerBloc({required this.repository}) : super(const ScannerInitialState()) {
    on<ScannerSearchEvent>(_onSearch);
    on<ScannerLoadMoreEvent>(_onLoadMore);
  }

  Future<void> _onSearch(
      ScannerSearchEvent event,
      Emitter<ScannerState> emit,
      ) async {
    _name = event.name.trim();
    _status = event.status;
    _page = 1;
    final requestId = ++_requestId;

    // Пустой запрос: возвращаемся к подсказке
    if (_name.isEmpty && _status == null) {
      emit(const ScannerInitialState());
      return;
    }

    emit(const ScannerLoadingState());
    try {
      final result = await repository.searchCharacters(
        name: _name,
        status: _status,
        page: 1,
      );
      if (requestId != _requestId) return;

      emit(
        ScannerLoadedState(
          characters: result.characters,
          count: result.count,
          hasMore: result.pages > 1,
        ),
      );
    } on Failure catch (failure) {
      if (requestId != _requestId) return;
      emit(ScannerErrorState(failure.message));
    } catch (_) {
      if (requestId != _requestId) return;
      emit(const ScannerErrorState(
        'Неизвестный сбой сканера. Повторить калибровку.',
      ));
    }
  }

  Future<void> _onLoadMore(
      ScannerLoadMoreEvent event,
      Emitter<ScannerState> emit,
      ) async {
    final current = state;
    if (current is! ScannerLoadedState ||
        !current.hasMore ||
        current.isLoadingMore) {
      return;
    }

    final requestId = _requestId;
    emit(current.copyWith(isLoadingMore: true));

    try {
      final nextPage = _page + 1;
      final result = await repository.searchCharacters(
        name: _name,
        status: _status,
        page: nextPage,
      );
      if (requestId != _requestId) return;

      _page = nextPage;
      emit(
        ScannerLoadedState(
          characters: [...current.characters, ...result.characters],
          count: result.count,
          hasMore: nextPage < result.pages,
        ),
      );
    } catch (_) {
      if (requestId != _requestId) return;
      // Не удалось подгрузить: оставляем то, что уже есть
      emit(current.copyWith(isLoadingMore: false));
    }
  }
}