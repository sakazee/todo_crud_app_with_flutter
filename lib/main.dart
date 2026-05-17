import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'data/repositories/todo_repository_impl.dart';
import 'presentation/providers/todo_provider.dart';
import 'presentation/screens/home_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  final repo = TodoRepositoryImpl();

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => TodoProvider(repo),
        ),
      ],
      child: MaterialApp(
        home: HomeScreen(),
      ),
    );
  }
}