import 'package:flutter/material.dart';

enum ChipVariant { defaultChip, outlined, colored }

class CustomChip extends StatelessWidget {
  final String label;
  final ChipVariant variant;
  final VoidCallback? onDeleted;
  final bool selected;

  const CustomChip({
    super.key,
    required this.label,
    this.variant = ChipVariant.defaultChip,
    this.onDeleted,
    this.selected = false,
  });

  @override
  Widget build(BuildContext context) {
    Color backgroundColor;
    Color textColor;
    BorderSide? border;

    switch (variant) {
      case ChipVariant.defaultChip:
        backgroundColor = selected
            ? Colors.blue.shade600
            : Colors.grey.shade300;
        textColor = selected ? Colors.white : Colors.black;
        border = null;
        break;
      case ChipVariant.outlined:
        backgroundColor = Colors.transparent;
        textColor = selected ? Colors.blue : Colors.black87;
        border = BorderSide(
          color: selected ? Colors.blue : Colors.grey,
          width: 1.2,
        );
        break;
      case ChipVariant.colored:
        backgroundColor = selected
            ? Colors.green.shade600
            : Colors.green.shade200;
        textColor = selected ? Colors.white : Colors.black;
        border = null;
        break;
    }

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      child: Chip(
        label: Text(
          label,
          style: TextStyle(color: textColor),
        ),
        backgroundColor: backgroundColor,
        side: border,
        deleteIcon: onDeleted != null
            ? const Icon(Icons.close, size: 18)
            : null,
        onDeleted: onDeleted,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        elevation: variant == ChipVariant.defaultChip && selected ? 2 : 0,
      ),
    );
  }
}
