import 'package:flutter/material.dart';

import '../../domain/entities/todo.dart';

class TodoItem extends StatelessWidget {
  final Todo todo;
  final VoidCallback onDelete;
  final Function(String) onUpdate;

  const TodoItem({
    required this.todo,
    required this.onDelete,
    required this.onUpdate,
  });

  void showEditDialog(BuildContext context) {
    String updated = todo.title;

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("Edit Todo"),
        content: TextField(
          controller: TextEditingController(text: todo.title),
          onChanged: (value) => updated = value,
        ),
        actions: [
          TextButton(
            onPressed: () {
              onUpdate(updated);
              Navigator.pop(context);
            },
            child: Text("Update"),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(todo.title),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            icon: Icon(Icons.edit),
            onPressed: () => showEditDialog(context),
          ),
          IconButton(
            icon: Icon(Icons.delete),
            onPressed: onDelete,
          ),
        ],
      ),
    );
  }
}