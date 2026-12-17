import 'package:flutter/material.dart';
import '../data/levels_data.dart';
import '../services/storage_service.dart';
import 'level_screen.dart';
import 'wrong_book_screen.dart';
import 'settings_screen.dart';

class HomeScreen extends StatefulWidget {
  final StorageService storage;
  HomeScreen({required this.storage});
  @override _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  void _refresh() => setState(() {});

  @override Widget build(BuildContext context) {
    final chapters = buildChapters();
    final storage = widget.storage;
    return Scaffold(
      appBar: AppBar(title: Text('数学闯关 · 补基础'), actions: [
        IconButton(icon: Icon(Icons.settings), onPressed: () async {
          await Navigator.push(context, MaterialPageRoute(builder: (_) => SettingsScreen(storage: storage)));
          _refresh();
        }),
      ]),
      body: Column(children: [
        Container(padding: EdgeInsets.all(16), color: Colors.blue[50], child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _stat('⭐', storage.stars.toString()), _stat('🪙', storage.coins.toString()), _stat('✦', storage.exp.toString()),
          ],
        )),
        Expanded(child: ListView.builder(itemCount: chapters.length, itemBuilder: (ctx, ci) {
          final ch = chapters[ci];
          return ExpansionTile(title: Text(ch.name), subtitle: Text(ch.description), children: ch.levels.map((lv) {
            final unlocked = storage.isLevelUnlocked(lv.id, lv.prerequisite);
            final stars = storage.levelStars(lv.id);
            return ListTile(
              leading: Icon(lv.isBoss ? Icons.sports_esports : Icons.menu_book, color: lv.isBoss ? Colors.red : Colors.blue),
              title: Text(lv.name),
              subtitle: Text('星星 $stars/3 ${unlocked ? '' : '（需前一关3星解锁）'}'),
              trailing: unlocked ? Icon(Icons.arrow_forward_ios, size: 16) : Icon(Icons.lock, size: 16),
              enabled: unlocked,
              onTap: () async {
                await Navigator.push(context, MaterialPageRoute(builder: (_) => LevelScreen(level: lv, storage: storage)));
                _refresh();
              },
            );
          }).toList());
        })),
      ]),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          await Navigator.push(context, MaterialPageRoute(builder: (_) => WrongBookScreen(storage: storage)));
          _refresh();
        },
        icon: Icon(Icons.book), label: Text('错题本 (${storage.getWrongQuestions().length})'),
      ),
    );
  }
  Widget _stat(String icon, String val) => Column(children: [Text(icon, style: TextStyle(fontSize: 22)), Text(val, style: TextStyle(fontWeight: FontWeight.bold))]);
}
