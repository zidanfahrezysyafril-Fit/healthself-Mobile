import 'package:flutter/material.dart';

class SuggestionChips extends StatelessWidget {
  final Function(String) onSelected;

  const SuggestionChips({super.key, required this.onSelected});

  @override
  Widget build(BuildContext context) {
    final suggestions = [
      'Saya sedang stres',
      'Saya sulit tidur',
      'Bagaimana mengurangi cemas?',
      'Tips menjaga kesehatan mental',
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: suggestions.map((text) {
          return Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: ActionChip(
              label: Text(text),
              onPressed: () => onSelected(text),
              backgroundColor: Theme.of(context).colorScheme.surface,
              side: BorderSide(
                color: Theme.of(context).colorScheme.outlineVariant,
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
