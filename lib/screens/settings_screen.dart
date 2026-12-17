import 'package:flutter/material.dart';
import '../services/storage_service.dart';

class SettingsScreen extends StatefulWidget {
  final StorageService storage;
  SettingsScreen({required this.storage});
  @override _SettingsScreenState createState() => _SettingsScreenState();
}
class _SettingsScreenState extends State<SettingsScreen> {
  late bool hint;
  late int diff;
  @override void initState() { super.initState(); hint = widget.storage.hintEnabled(); diff = widget.storage.difficultyMode(); }
  @override Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text('设置')), body: ListView(padding: EdgeInsets.all(16), children: [
      SwitchListTile(title: Text('显示思路提示'), value: hint, onChanged: (v) { setState(() => hint = v); widget.storage.hintEnabled = v; }),
      ListTile(title: Text('题目难度'), subtitle: Text(['自动适配','始终基础','基础+中档'][diff]), trailing: DropdownButton<int>(value: diff, items: [0,1,2].map((d) => DropdownMenuItem(value: d, child: Text(['自动适配','始终基础','基础+中档'][d]))).toList(), onChanged: (v) { if(v!=null){setState(()=>diff=v); widget.storage.difficultyMode = v;} })),
      ListTile(title: Text('成就徽章'), subtitle: Text(widget.storage.badges.join('、').isEmpty ? '暂无' : widget.storage.badges.join('、'))),
      ListTile(title: Text('关于'), subtitle: Text('适配河北承德地区教材教案 · 基础补漏专用')),
    ]));
  }
}
