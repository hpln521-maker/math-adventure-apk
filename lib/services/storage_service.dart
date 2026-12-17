import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/question.dart';

class StorageService {
  static final StorageService _i = StorageService._internal();
  factory StorageService() => _i;
  StorageService._internal();
  SharedPreferences? _prefs;

  Future<void> init() async { _prefs = await SharedPreferences.getInstance(); }

  int get stars => _prefs?.getInt('stars') ?? 0;
  set stars(int v) => _prefs?.setInt('stars', v);
  int get coins => _prefs?.getInt('coins') ?? 0;
  set coins(int v) => _prefs?.setInt('coins', v);
  int get exp => _prefs?.getInt('exp') ?? 0;
  set exp(int v) => _prefs?.setInt('exp', v);

  int levelStars(String id) => _prefs?.getInt('level_$id') ?? 0;
  void setLevelStars(String id, int s) => _prefs?.setInt('level_$id', s);

  bool isLevelUnlocked(String id, String prereq) {
    if (prereq.isEmpty) return true;
    return (levelStars(prereq) >= 3);
  }

  List<String> get badges => _prefs?.getStringList('badges') ?? [];
  void addBadge(String b) {
    final l = badges;
    if (!l.contains(b)) { l.add(b); _prefs?.setStringList('badges', l); }
  }

  bool get hintEnabled => _prefs?.getBool('hint_enabled') ?? true;
  set hintEnabled(bool v) => _prefs?.setBool('hint_enabled', v);
  int get difficultyMode => _prefs?.getInt('difficulty_mode') ?? 0; // 0=自动,1=基础,2=中档
  set difficultyMode(int v) => _prefs?.setInt('difficulty_mode', v);

  List<Question> getWrongQuestions() {
    final s = _prefs?.getString('wrong_questions') ?? '[]';
    try { return (jsonDecode(s) as List).map((e) => Question.fromJson(e)).toList(); } catch (_) { return []; }
  }
  void saveWrongQuestions(List<Question> qs) => _prefs?.setString('wrong_questions', jsonEncode(qs.map((q) => q.toJson()).toList()));
  void addWrongQuestion(Question q) {
    final l = getWrongQuestions();
    if (!l.any((x) => x.id == q.id)) { l.add(q); saveWrongQuestions(l); }
  }
  void removeWrongQuestion(String id) {
    final l = getWrongQuestions().where((q) => q.id != id).toList();
    saveWrongQuestions(l);
  }
}
