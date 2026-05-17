import 'package:flutter/material.dart';
import '../../domain/entities/todo.dart';
import '../../domain/repositories/todo_repository.dart';

class TodoProvider extends ChangeNotifier {
  final TodoRepository repository;

  TodoProvider(this.repository);

  List<Todo> get todos => repository.getTodos();

  void addTodo(String title) {
    if (title.isEmpty) return;

    final todo = Todo(
      id: DateTime.now().toString(),
      title: title,
    );

    repository.addTodo(todo);
    notifyListeners();
  }

  void deleteTodo(String id) {
    repository.deleteTodo(id);
    notifyListeners();
  }
}