import 'question.dart';

class Level {
  final String id;
  final String chapter;
  final String name;
  final String prerequisite;
  final List<Question> questions;
  final bool isBoss;
  final int minStarsToPass;

  Level({required this.id, required this.chapter, required this.name,
    required this.prerequisite, required this.questions, this.isBoss = false,
    this.minStarsToPass = 3});
}

class Chapter {
  final String id;
  final String name;
  final String description;
  final List<Level> levels;
  Chapter({required this.id, required this.name, required this.description, required this.levels});
}
