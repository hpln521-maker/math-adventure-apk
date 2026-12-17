import '../models/question.dart';
import 'storage_service.dart';
import '../data/levels_data.dart';

class GameService {
  final StorageService storage;
  GameService(this.storage);

  // 调试指令钩子：以后用户说「孩子卡在第X关」时，直接改这里
  final Map<String, double> levelDifficultyOverride = {};
  final Map<String, bool> levelHintOverride = {};
  final Set<String> rewardLevels = {};
  final Set<String> mediumBoostLevels = {};
  bool wrongBookRegenerate = false;

  List<Question> getQuestionsForLevel(String levelId) {
    for (var ch in buildChapters()) {
      for (var lv in ch.levels) {
        if (lv.id == levelId) return List<Question>.from(lv.questions);
      }
    }
    return [];
  }

  List<Question> applyDifficulty(List<Question> qs, String levelId) {
    final mode = storage.difficultyMode();
    var list = List<Question>.from(qs);
    if (rewardLevels.contains(levelId)) {
      list = list.where((q) => q.difficulty == Difficulty.basic).toList();
      if (list.length < 4) list = qs.sublist(0, 4);
      return list;
    }
    if (mediumBoostLevels.contains(levelId)) {
      final basics = list.where((q) => q.difficulty == Difficulty.basic).toList();
      final meds = list.where((q) => q.difficulty == Difficulty.medium).toList();
      if (meds.length < 2 && basics.length > 3) {
        final extra = basics.getRange(2, basics.length).map((q) => Question(
          id: q.id + '_m', levelId: q.levelId, topic: q.topic,
          question: q.question.replaceAll('?', '（变式）？'), hint: q.hint,
          options: q.options, correctIndex: q.correctIndex, difficulty: Difficulty.medium)).toList();
        return [...basics.take(3), ...extra.take(2)];
      }
    }
    if (mode == 1) return list.where((q) => q.difficulty == Difficulty.basic).toList();
    if (mode == 2) return list;
    return list;
  }

  bool shouldShowHint(String levelId) =>
      levelHintOverride[levelId] ?? storage.hintEnabled();

  void onWrongAnswer(Question q, int consecutiveWrong, void Function(String) showHint) {
    storage.addWrongQuestion(q);
    if (shouldShowHint(q.levelId)) showHint(q.hint);
    if (consecutiveWrong >= 2) {
      // 连续答错：自动降难度、换同类基础题（由关卡页重新取基础题）
      levelDifficultyOverride[q.levelId] = 0.5;
    }
  }

  void onPassLevel(String levelId, int stars) {
    final old = storage.levelStars(levelId);
    if (stars > old) storage.setLevelStars(levelId, stars);
    storage.stars += stars;
    storage.coins += stars * 10;
    storage.exp += stars * 5;
    if (stars >= 3) storage.addBadge('${levelId}_三星');
    if (storage.stars >= 10) storage.addBadge('星星收藏家');
    if (storage.getWrongQuestions().isEmpty) storage.addBadge('错题清零');
  }
}
