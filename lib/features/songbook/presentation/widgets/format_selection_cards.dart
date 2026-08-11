import 'package:flutter/material.dart';

class FormatSelectionCards extends StatelessWidget {
  final String selectedFormat;
  final ValueChanged<String> onFormatSelected;

  const FormatSelectionCards({
    super.key,
    required this.selectedFormat,
    required this.onFormatSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _FormatCard(
            title: 'Chord Chart',
            icon: Icons.library_music,
            isSelected: selectedFormat == 'chord_chart',
            onTap: () => onFormatSelected('chord_chart'),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _FormatCard(
            title: 'Lyrics',
            icon: Icons.subject,
            isSelected: selectedFormat == 'lyrics',
            onTap: () => onFormatSelected('lyrics'),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _FormatCard(
            title: 'Sheet Music',
            icon: Icons.music_note,
            isSelected: selectedFormat == 'sheet_music',
            onTap: () => onFormatSelected('sheet_music'),
          ),
        ),
      ],
    );
  }
}

class _FormatCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const _FormatCard({
    required this.title,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = isSelected ? theme.colorScheme.primary : theme.colorScheme.surfaceVariant;
    final textColor = isSelected ? theme.colorScheme.onPrimary : theme.colorScheme.onSurfaceVariant;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? theme.colorScheme.primary : Colors.transparent,
            width: 2,
          ),
        ),
        child: Column(
          children: [
            Icon(icon, color: textColor, size: 32),
            const SizedBox(height: 8),
            Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(color: textColor, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
