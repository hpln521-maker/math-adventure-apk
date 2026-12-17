import 'package:flutter/material.dart';
import 'dart:math';

class EncourageDialog {
  static final List<String> _words = [
    '太棒了！又掌握一个知识点，继续加油！',
    '你做得很好！每一步都在进步，承德加油少年！',
    '过关啦！基础越来越扎实，信心一点点攒起来！',
    '真厉害！坚持每天闯一关，数学一定会变简单！',
    '完成目标！你比昨天更强了，继续保持！',
  ];
  static void show(BuildContext context, {bool isBoss = false}) {
    final msg = isBoss ? 'Boss 关也拿下了！你是真正的数学小勇士！' : _words[Random().nextInt(_words.length)];
    showDialog(context: context, builder: (_) => AlertDialog(
      title: Text(isBoss ? '🏆 通关成功！' : '🎉 恭喜过关！'),
      content: Column(mainAxisSize: MainAxisSize.min, children: [
        Icon(Icons.star, color: Colors.amber, size: 56),
        SizedBox(height: 12), Text(msg, textAlign: TextAlign.center),
      ]),
      actions: [TextButton(onPressed: () => Navigator.pop(context), child: Text('继续闯关'))],
    ));
  }
}
