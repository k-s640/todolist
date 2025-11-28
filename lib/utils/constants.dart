import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Colors.blue;
  static const Color accent = Colors.blueAccent;
  static const Color background = Colors.white;
  static const Color text = Colors.black87;
  static const Color textSecondary = Colors.grey;
}

class AppStrings {
  static const String appTitle = 'Todo List';
  static const String noTodos = 'No tasks yet!';
  static const String addTodo = 'Add Task';
  static const String editTodo = 'Edit Task';
  static const String titleLabel = 'Title';
  static const String save = 'Save';
}

enum Priority { high, medium, low }

extension PriorityExtension on Priority {
  Color get color {
    switch (this) {
      case Priority.high:
        return Colors.red;
      case Priority.medium:
        return Colors.orange;
      case Priority.low:
        return Colors.green;
    }
  }

  String get label {
    switch (this) {
      case Priority.high:
        return 'High';
      case Priority.medium:
        return 'Medium';
      case Priority.low:
        return 'Low';
    }
  }
}

enum TodoStatus { todo, inProgress, done }

extension TodoStatusExtension on TodoStatus {
  String get label {
    switch (this) {
      case TodoStatus.todo:
        return 'Todo';
      case TodoStatus.inProgress:
        return 'In Progress';
      case TodoStatus.done:
        return 'Done';
    }
  }

  Color get color {
    switch (this) {
      case TodoStatus.todo:
        return Colors.blue[50]!;
      case TodoStatus.inProgress:
        return Colors.orange[50]!;
      case TodoStatus.done:
        return Colors.green[50]!;
    }
  }
}
