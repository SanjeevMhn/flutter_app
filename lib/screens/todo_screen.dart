import 'package:flutter/material.dart';
import 'package:todo_app/models/todo_model.dart';
import 'package:todo_app/widgets/todo_card.dart';

class TodoApp extends StatefulWidget {
  const TodoApp({super.key});
  @override
  State<StatefulWidget> createState() => _TodoAppState();
}

class _TodoAppState extends State<TodoApp> {
  final List<TodoItem> _todos = [
    TodoItem(id: 1, title: "Clean Kitchen"),
    TodoItem(id: 2, title: "Do Laundry"),
    TodoItem(id: 3, title: "Go grocery shopping"),
    TodoItem(id: 4, title: "Meet Jane at Coffee Shop"),
  ];

  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  int _editTodoId = 0;

  void _addTodo() {
    if (_controller.text.isNotEmpty) {
      if (_editTodoId == 0) {
        setState(() {
          _todos.add(TodoItem(id: _todos.length, title: _controller.text));
          _controller.clear();
          _editTodoId = 0;
        });
      } else {
        setState(() {
          final item = _todos.firstWhere((todo) => todo.id == _editTodoId);
          item.title = _controller.text;
          _controller.clear();
          _editTodoId = 0;
        });
      }
    }
  }

  void _editTodo(int id) {
    setState(() {
      _editTodoId = 0;
      var editItem = _todos.firstWhere((item) => item.id == id);
      _editTodoId = editItem.id;
      _controller.text = editItem.title;
      _focusNode.requestFocus();
    });
  }

  void _deleteTodo(int id) {
    setState(() {
      _todos.removeAt(id);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Todo App", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.amber,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    focusNode: _focusNode,
                    decoration: const InputDecoration(
                      hintText: "Add new task...",
                    ),
                  ),
                ),
                if (_controller.text != "")
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () {
                          setState(() {
                            _editTodoId = 0;
                            _controller.clear();
                          });
                        },
                      ),
                      SizedBox(width: 2.5),
                    ],
                  ),

                IconButton(icon: const Icon(Icons.add), onPressed: _addTodo),
              ],
            ),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: _todos.length,
              itemBuilder: (context, index) {
                return TodoCard(
                  item: _todos[index],
                  onToggle: (val) {
                    setState(() {
                      _todos[index].isDone = val!;
                    });
                  },
                  onDelete: () {
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return AlertDialog(
                          title: const Text("Confirm Delete"),
                          content: const Text(
                            "Are you sure you want to remove this task?",
                          ),
                          actions: [
                            TextButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              child: const Text("Cancel"),
                            ),
                            TextButton(
                              onPressed: () {
                                _deleteTodo(index);
                                Navigator.pop(context);
                              },
                              child: const Text("Delete"),
                            ),
                          ],
                        );
                      },
                    );
                  },
                  onEdit: (int? val) {
                    _editTodo(val!);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
