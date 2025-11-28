import 'package:flutter/material.dart';
import '../utils/constants.dart';
import 'todo_item.dart';

class KanbanColumn extends StatelessWidget {
  final TodoStatus status;
  final List<Map<String, dynamic>> todos;
  final Function(Map<String, dynamic> todo) onDrop;
  final Function(int index) onTapItem;
  final Function(int index) onDeleteItem;

  const KanbanColumn({
    super.key,
    required this.status,
    required this.todos,
    required this.onDrop,
    required this.onTapItem,
    required this.onDeleteItem,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: DragTarget<Map<String, dynamic>>(
        onWillAccept: (data) => true,
        onAccept: (data) {
          onDrop(data);
        },
        builder: (context, candidateData, rejectedData) {
          return Container(
            margin: const EdgeInsets.all(8.0),
            decoration: BoxDecoration(
              color: status.color,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Text(
                    status.label,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.text,
                    ),
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: todos.length,
                    itemBuilder: (context, index) {
                      final todo = todos[index];
                      return Draggable<Map<String, dynamic>>(
                        data: todo,
                        feedback: SizedBox(
                          width: 250,
                          child: Opacity(
                            opacity: 0.8,
                            child: TodoItem(
                              title: todo['title'],
                              dueDate: todo['dueDate'],
                              priority: todo['priority'] ?? Priority.medium,
                              onTap: () {},
                            ),
                          ),
                        ),
                        childWhenDragging: Opacity(
                          opacity: 0.5,
                          child: TodoItem(
                            title: todo['title'],
                            dueDate: todo['dueDate'],
                            priority: todo['priority'] ?? Priority.medium,
                            onTap: () {},
                          ),
                        ),
                        child: Dismissible(
                          key: UniqueKey(), // Use a unique key for dismissible
                          direction: DismissDirection.endToStart,
                          onDismissed: (direction) => onDeleteItem(index),
                          background: Container(
                            color: Colors.red,
                            alignment: Alignment.centerRight,
                            padding: const EdgeInsets.only(right: 20),
                            child: const Icon(
                              Icons.delete,
                              color: Colors.white,
                            ),
                          ),
                          child: TodoItem(
                            title: todo['title'],
                            dueDate: todo['dueDate'],
                            priority: todo['priority'] ?? Priority.medium,
                            onTap: () => onTapItem(index),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
