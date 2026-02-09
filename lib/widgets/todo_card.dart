import 'package:flutter/material.dart';
import 'package:todo_app/models/todo_model.dart';

class TodoCard extends StatelessWidget {
  final TodoItem item;
  final Function(bool?) onToggle;
  final VoidCallback onDelete;
  final Function(int?) onEdit;

  const TodoCard({
    super.key,
    required this.item,
    required this.onToggle,
    required this.onDelete,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Row(
        children: [
          Expanded(
            child: CheckboxListTile(
              title: Text(
                item.title,
                style: TextStyle(
                  decoration: item.isDone ? TextDecoration.lineThrough : null,
                ),
              ),
              controlAffinity: ListTileControlAffinity.leading,
              value: item.isDone,
              onChanged: onToggle,
            ),
          ),
          if (!item.isDone)
            IconButton(
              onPressed: () {
                onEdit(item.id);
              },
              icon: const Icon(Icons.edit),
            ),
          IconButton(onPressed: onDelete, icon: const Icon(Icons.delete)),
        ],
      ),
    );
  }
}
