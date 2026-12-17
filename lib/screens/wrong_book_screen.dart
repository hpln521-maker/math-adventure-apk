import 'package:flutter/material.dart';
import '../services/storage_service.dart';
import '../services/game_service.dart';
import '../models/question.dart';

class WrongBookScreen extends StatefulWidget {
  final StorageService storage;
  WrongBookScreen({required this.storage});
  @override _WrongBookScreenState createState() => _WrongBookScreenState();
}

class _WrongBookScreenState extends State<WrongBookScreen> {
  late List<Question> qs;
  int idx = 0;
  @override void initState() { super.initState(); qs = widget.storage.getWrongQuestions(); }
  void _check(int c) {
    if (c == qs[idx].correctIndex) {
      widget.storage.removeWrongQuestion(qs[idx].id);
      setState(() { qs.removeAt(idx); if (idx >= qs.length && qs.isNotEmpty) idx = qs.length - 1; });
      if (qs.isEmpty) Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('再想想，提示：${qs[idx].hint}')));
    }
  }
  @override Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text('错题本 (${qs.length})')), body: qs.isEmpty
      ? Center(child: Text('错题已全部清零，太棒了！'))
      : Padding(padding: EdgeInsets.all(20), child: Column(children: [
          Text('第 ${idx+1}/${qs.length} 题', style: TextStyle(color: Colors.grey)),
          SizedBox(height: 12), Text(qs[idx].question, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          SizedBox(height: 20),
          ...List.generate(qs[idx].options.length, (i) => ListTile(title: Text('${String.fromCharCode(65+i)}. ${qs[idx].options[i]}'), onTap: () => _check(i))),
        ])));
  }
}
