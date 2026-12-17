import 'package:flutter/material.dart';
import '../models/level.dart';
import '../models/question.dart';
import '../services/storage_service.dart';
import '../services/game_service.dart';
import '../widgets/encourage_dialog.dart';

class LevelScreen extends StatefulWidget {
  final Level level;
  final StorageService storage;
  LevelScreen({required this.level, required this.storage});
  @override _LevelScreenState createState() => _LevelScreenState();
}

class _LevelScreenState extends State<LevelScreen> {
  late GameService game;
  late List<Question> questions;
  int idx = 0;
  int stars = 0;
  int consecutiveWrong = 0;
  int? selected;

  @override void initState() {
    super.initState();
    game = GameService(widget.storage);
    questions = game.applyDifficulty(game.getQuestionsForLevel(widget.level.id), widget.level.id);
  }

  void _answer(int choice) {
    setState(() => selected = choice);
    final q = questions[idx];
    if (choice == q.correctIndex) {
      stars++;
      consecutiveWrong = 0;
      widget.storage.removeWrongQuestion(q.id);
      Future.delayed(Duration(milliseconds: 500), () {
        if (idx + 1 >= questions.length) {
          int got = stars >= 5 ? 3 : (stars >= 3 ? 2 : 1);
          game.onPassLevel(widget.level.id, got);
          EncourageDialog.show(context, isBoss: widget.level.isBoss);
        } else {
          setState(() { idx++; selected = null; });
        }
      });
    } else {
      consecutiveWrong++;
      game.onWrongAnswer(q, consecutiveWrong, (hint) {
        showDialog(context: context, builder: (_) => AlertDialog(
          title: Text('思路提示'), content: Text(hint),
          actions: [TextButton(onPressed: () => Navigator.pop(context), child: Text('再想想'))],
        ));
      });
      if (consecutiveWrong >= 2) {
        // 降难度换同类基础题：重新筛基础题
        setState(() {
          questions = game.getQuestionsForLevel(widget.level.id).where((x) => x.difficulty == Difficulty.basic).toList();
          idx = 0; stars = 0; consecutiveWrong = 0; selected = null;
        });
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('已为你切换到更基础的同类题目，慢慢来')));
      }
    }
  }

  @override Widget build(BuildContext context) {
    if (questions.isEmpty) return Scaffold(appBar: AppBar(title: Text(widget.level.name)), body: Center(child: Text('暂无题目')));
    final q = questions[idx];
    return Scaffold(
      appBar: AppBar(title: Text(widget.level.name), leading: IconButton(icon: Icon(Icons.close), onPressed: () => Navigator.pop(context))),
      body: Padding(padding: EdgeInsets.all(20), child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        LinearProgressIndicator(value: (idx + 1) / questions.length),
        SizedBox(height: 20),
        Text('第 ${idx + 1}/${questions.length} 题', style: TextStyle(color: Colors.grey)),
        SizedBox(height: 10),
        Text(q.question, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        SizedBox(height: 24),
        ...List.generate(q.options.length, (i) => Padding(padding: EdgeInsets.only(bottom: 12), child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: selected == null ? null : (i == q.correctIndex ? Colors.green : (selected == i ? Colors.red : null)),
            padding: EdgeInsets.symmetric(vertical: 14),
          ),
          onPressed: selected != null ? null : () => _answer(i),
          child: Align(alignment: Alignment.centerLeft, child: Text('${String.fromCharCode(65+i)}. ${q.options[i]}')),
        ))),
        Spacer(),
        if (game.shouldShowHint(q.levelId)) TextButton.icon(icon: Icon(Icons.lightbulb_outline), label: Text('看思路提示（不给答案）'), onPressed: () => showDialog(context: context, builder: (_) => AlertDialog(title: Text('思路提示'), content: Text(q.hint)))),
      ])),
    );
  }
}
