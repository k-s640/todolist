import 'package:flutter/material.dart';
import '../utils/constants.dart';
import '../widgets/kanban_column.dart';

import 'add_todo_screen.dart';
import 'edit_todo_screen.dart';

class TodoListScreen extends StatefulWidget {
  const TodoListScreen({super.key});

  @override
  State<TodoListScreen> createState() => _TodoListScreenState();
}

class _TodoListScreenState extends State<TodoListScreen> {
  // Simple list of todos.
  // Using a Map for simplicity: {'id': String, 'title': String, 'status': TodoStatus, 'dueDate': DateTime?, 'priority': Priority}
  // Added 'id' to uniquely identify tasks for drag and drop
  final List<Map<String, dynamic>> _todos = [];

  void _addTodo() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AddTodoScreen()),
    );

    if (result != null && result is Map<String, dynamic>) {
      setState(() {
        _todos.add({
          'id': DateTime.now().toString(), // Simple unique ID
          'title': result['title'],
          'status': TodoStatus.todo,
          'dueDate': result['dueDate'],
          'priority': result['priority'] ?? Priority.medium,
        });
      });
    }
  }

  void _editTodo(Map<String, dynamic> todo) async {
    final index = _todos.indexOf(todo);
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder:
            (context) => EditTodoScreen(
              initialTitle: todo['title'],
              initialDate: todo['dueDate'],
              initialPriority: todo['priority'] ?? Priority.medium,
            ),
      ),
    );

    if (result != null && result is Map<String, dynamic>) {
      setState(() {
        _todos[index]['title'] = result['title'];
        _todos[index]['dueDate'] = result['dueDate'];
        _todos[index]['priority'] = result['priority'];
      });
    }
  }

  void _deleteTodo(Map<String, dynamic> todo) {
    setState(() {
      _todos.remove(todo);
    });
  }

  void _updateTodoStatus(Map<String, dynamic> todo, TodoStatus newStatus) {
    setState(() {
      final index = _todos.indexWhere((t) => t['id'] == todo['id']);
      if (index != -1) {
        _todos[index]['status'] = newStatus;
      }
    });
  }

  List<Map<String, dynamic>> _getTodosByStatus(TodoStatus status) {
    return _todos.where((todo) => todo['status'] == status).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.appTitle),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: Row(
        children: [
          KanbanColumn(
            status: TodoStatus.todo,
            todos: _getTodosByStatus(TodoStatus.todo),
            onDrop: (todo) => _updateTodoStatus(todo, TodoStatus.todo),
            onTapItem:
                (index) => _editTodo(_getTodosByStatus(TodoStatus.todo)[index]),
            onDeleteItem:
                (index) =>
                    _deleteTodo(_getTodosByStatus(TodoStatus.todo)[index]),
          ),
          KanbanColumn(
            status: TodoStatus.inProgress,
            todos: _getTodosByStatus(TodoStatus.inProgress),
            onDrop: (todo) => _updateTodoStatus(todo, TodoStatus.inProgress),
            onTapItem:
                (index) =>
                    _editTodo(_getTodosByStatus(TodoStatus.inProgress)[index]),
            onDeleteItem:
                (index) => _deleteTodo(
                  _getTodosByStatus(TodoStatus.inProgress)[index],
                ),
          ),
          KanbanColumn(
            status: TodoStatus.done,
            todos: _getTodosByStatus(TodoStatus.done),
            onDrop: (todo) => _updateTodoStatus(todo, TodoStatus.done),
            onTapItem:
                (index) => _editTodo(_getTodosByStatus(TodoStatus.done)[index]),
            onDeleteItem:
                (index) =>
                    _deleteTodo(_getTodosByStatus(TodoStatus.done)[index]),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addTodo,
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.add),
      ),
    );
  }
}
