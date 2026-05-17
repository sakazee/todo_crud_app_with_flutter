import '../../domain/entities/todo.dart';
import '../../domain/repositories/todo_repository.dart';

class TodoRepositoryImpl implements TodoRepository {
  final List<Todo> _todos = [];

  @override
  List<Todo> getTodos() {
    return _todos;
  }

  @override
  void addTodo(Todo todo) {
    _todos.add(todo);
  }

  @override
  void deleteTodo(String id) {
    _todos.removeWhere((todo) => todo.id == id);
  }
}