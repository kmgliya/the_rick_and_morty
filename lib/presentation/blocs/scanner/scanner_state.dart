import 'package:equatable/equatable.dart';
import '../../../domain/entities/character.dart';

abstract class ScannerState extends Equatable {
  const ScannerState();

  @override
  List<Object?> get props => [];
}

/// Ничего ещё не искали
class ScannerInitialState extends ScannerState {
  const ScannerInitialState();
}

class ScannerLoadingState extends ScannerState {
  const ScannerLoadingState();
}

class ScannerLoadedState extends ScannerState {
  final List<Character> characters;
  final int count; // info.count из API
  final bool hasMore;
  final bool isLoadingMore;

  const ScannerLoadedState({
    required this.characters,
    required this.count,
    required this.hasMore,
    this.isLoadingMore = false,
  });

  ScannerLoadedState copyWith({bool? isLoadingMore}) {
    return ScannerLoadedState(
      characters: characters,
      count: count,
      hasMore: hasMore,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }

  @override
  List<Object?> get props => [characters, count, hasMore, isLoadingMore];
}

class ScannerErrorState extends ScannerState {
  final String message;

  const ScannerErrorState(this.message);

  @override
  List<Object?> get props => [message];
}