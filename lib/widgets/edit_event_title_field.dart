import 'package:flutter/material.dart';

class EditEventTitleField extends StatelessWidget {
  final TextEditingController controller;

  const EditEventTitleField({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: TextField(
        controller: controller,
        decoration: const InputDecoration(
          labelText: 'Title',
          border: OutlineInputBorder(),
        ),
      ),
    );
  }
}