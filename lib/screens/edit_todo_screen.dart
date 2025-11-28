import 'package:flutter/material.dart';
import '../utils/constants.dart';
import '../widgets/todo_input_form.dart';

class EditTodoScreen extends StatefulWidget {
  final String initialTitle;
  final DateTime? initialDate;
  final Priority initialPriority;

  const EditTodoScreen({
    super.key,
    required this.initialTitle,
    this.initialDate,
    this.initialPriority = Priority.medium,
  });

  @override
  State<EditTodoScreen> createState() => _EditTodoScreenState();
}

class _EditTodoScreenState extends State<EditTodoScreen> {
  late TextEditingController _controller;
  DateTime? _selectedDate;
  late Priority _selectedPriority;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialTitle);
    _selectedDate = widget.initialDate;
    _selectedPriority = widget.initialPriority;
  }

  void _saveTodo() {
    if (_controller.text.isNotEmpty) {
      Navigator.pop(context, {
        'title': _controller.text,
        'dueDate': _selectedDate,
        'priority': _selectedPriority,
      });
    }
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final initial = _selectedDate ?? now;
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: now.subtract(
        const Duration(days: 365),
      ), // Allow past dates for editing
      lastDate: DateTime(now.year + 5),
    );

    if (pickedDate != null) {
      setState(() {
        _selectedDate = pickedDate;
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.editTodo)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TodoInputForm(controller: _controller),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: Text(
                    _selectedDate == null
                        ? 'No Date Selected'
                        : 'Due: ${_selectedDate!.year}/${_selectedDate!.month}/${_selectedDate!.day}',
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
                TextButton.icon(
                  onPressed: _pickDate,
                  icon: const Icon(Icons.calendar_today),
                  label: const Text('Select Date'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<Priority>(
              value: _selectedPriority,
              decoration: const InputDecoration(
                labelText: 'Priority',
                border: OutlineInputBorder(),
              ),
              items:
                  Priority.values.map((priority) {
                    return DropdownMenuItem(
                      value: priority,
                      child: Row(
                        children: [
                          Icon(Icons.circle, color: priority.color, size: 16),
                          const SizedBox(width: 8),
                          Text(priority.label),
                        ],
                      ),
                    );
                  }).toList(),
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    _selectedPriority = value;
                  });
                }
              },
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _saveTodo,
              child: const Text(AppStrings.save),
            ),
          ],
        ),
      ),
    );
  }
}
