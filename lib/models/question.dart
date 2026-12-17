class Question {
  final String id;
  final String levelId;
  final String topic;
  final String question;
  final String hint;
  final List<String> options;
  final int correctIndex;
  final Difficulty difficulty;
  final String? scene;

  Question({required this.id, required this.levelId, required this.topic,
    required this.question, required this.hint, required this.options,
    required this.correctIndex, this.difficulty = Difficulty.basic, this.scene});

  Map<String, dynamic> toJson() => {
    'id': id, 'levelId': levelId, 'topic': topic, 'question': question,
    'hint': hint, 'options': options, 'correctIndex': correctIndex,
    'difficulty': difficulty.index, 'scene': scene,
  };
  factory Question.fromJson(Map<String, dynamic> j) => Question(
    id: j['id'], levelId: j['levelId'], topic: j['topic'], question: j['question'],
    hint: j['hint'], options: List<String>.from(j['options']), correctIndex: j['correctIndex'],
    difficulty: Difficulty.values[j['difficulty'] ?? 0], scene: j['scene'],
  );
}

enum Difficulty { basic, medium }
