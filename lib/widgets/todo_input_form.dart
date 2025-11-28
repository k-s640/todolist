import 'package:flutter/material.dart';
import '../utils/constants.dart';

class TodoInputForm extends StatelessWidget {
  final TextEditingController controller;
  final String label;

  const TodoInputForm({
    super.key,
    required this.controller,
    this.label = AppStrings.titleLabel,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
        focusedBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.primary, width: 2),
        ),
      ),
      autofocus: true,
    );
  }
}
