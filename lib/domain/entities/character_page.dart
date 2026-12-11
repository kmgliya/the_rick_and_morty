import 'package:equatable/equatable.dart';
import 'character.dart';


class CharacterPage extends Equatable {
  final List<Character> characters;
  final int count;
  final int pages;

  const CharacterPage({
    required this.characters,
    required this.count,
    required this.pages,
  });


  static const CharacterPage empty = CharacterPage(
    characters: [],
    count: 0,
    pages: 0,
  );

  @override
  List<Object?> get props => [characters, count, pages];
}