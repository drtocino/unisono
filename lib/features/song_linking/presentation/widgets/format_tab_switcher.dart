import 'package:flutter/material.dart';

class FormatTabSwitcher extends StatelessWidget {
  final List<String> availableFormats;
  final String currentFormat;
  final Function(String) onFormatChanged;

  const FormatTabSwitcher({
    super.key,
    required this.availableFormats,
    required this.currentFormat,
    required this.onFormatChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: availableFormats.map((format) {
        final isSelected = format == currentFormat;
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4.0),
          child: ChoiceChip(
            label: Text(format.toUpperCase()),
            selected: isSelected,
            onSelected: (_) => onFormatChanged(format),
          ),
        );
      }).toList(),
    );
  }
}
