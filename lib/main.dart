import 'package:flutter/material.dart';
import 'services/storage_service.dart';
import 'screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await StorageService().init();
  runApp(MathApp());
}

class MathApp extends StatelessWidget {
  @override Widget build(BuildContext context) {
    return MaterialApp(
      title: '数学闯关',
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      home: HomeScreen(storage: StorageService()),
      debugShowCheckedModeBanner: false,
    );
  }
}
