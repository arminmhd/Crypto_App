import 'package:flutter/material.dart';

class RecentSearchChip extends StatelessWidget {
  final String text;
  final VoidCallback onTap;

  const RecentSearchChip({super.key, required this.text, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InputChip(
      label: Text(text),
      onPressed: onTap,
      backgroundColor: Colors.grey.shade800,
      deleteIcon: const Icon(Icons.close, size: 16),
      onDeleted: onTap,
    );
  }
}
