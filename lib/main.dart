import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task_manager/controller.dart';
import 'package:task_manager/loginscreen.dart';

void main() {
  runApp(ChangeNotifierProvider(create: (_) => Controller(), child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: Loginscreen());
  }
}
