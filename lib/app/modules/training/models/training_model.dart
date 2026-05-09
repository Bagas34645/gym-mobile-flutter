class ExerciseModel {
  final String id;
  final String name;
  final String description;
  final String category;
  final String emoji;
  final String sets;
  final String level;
  final List<String> steps;
  final List<String> tips;
  final List<String> muscles;

  ExerciseModel({
    required this.id,
    required this.name,
    required this.description,
    required this.category,
    required this.emoji,
    required this.sets,
    required this.level,
    required this.steps,
    required this.tips,
    required this.muscles,
  });
}
