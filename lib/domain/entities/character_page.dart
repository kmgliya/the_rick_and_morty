import 'package:equatable/equatable.dart';
import 'character.dart';

/// Одна страница результатов поиска + данные из поля info
class CharacterPage extends Equatable {
  final List<Character> characters;
  final int count; // info.count: сколько всего найдено
  final int pages; // info.pages: сколько всего страниц

  const CharacterPage({
    required this.characters,
    required this.count,
    required this.pages,
  });

  /// API отвечает 404, когда ничего не найдено. Мы превращаем это в пустую страницу.
  static const CharacterPage empty = CharacterPage(
    characters: [],
    count: 0,
    pages: 0,
  );

  @override
  List<Object?> get props => [characters, count, pages];
}