import 'package:flutter/material.dart';
import '../utils/constants.dart';

class TodoItem extends StatelessWidget {
  final String title;
  final DateTime? dueDate;
  final Priority priority;
  final VoidCallback onTap;

  const TodoItem({
    super.key,
    required this.title,
    this.dueDate,
    this.priority = Priority.medium,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      elevation: 2,
      child: IntrinsicHeight(
        child: Row(
          children: [
            Container(
              width: 6,
              decoration: BoxDecoration(
                color: priority.color,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(4),
                  bottomLeft: Radius.circular(4),
                ),
              ),
            ),
            Expanded(
              child: ListTile(
                onTap: onTap,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 4,
                ),
                title: Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.w500),
                ),
                subtitle:
                    dueDate != null
                        ? Text(
                          'Due: ${dueDate!.year}/${dueDate!.month}/${dueDate!.day}',
                          style: const TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 12,
                          ),
                        )
                        : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
