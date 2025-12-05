import 'package:flutter/material.dart';
import 'package:flutter_binding/home.dart';
import 'package:flutter_binding/resume.dart';
import 'package:provider/provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => ResumeProvider())],
      child: MaterialApp(debugShowCheckedModeBanner: false, home: Home()),
    );
  }
}
