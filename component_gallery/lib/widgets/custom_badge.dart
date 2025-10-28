import 'package:flutter/material.dart';

/// Enum para las variantes del badge
enum BadgeVariant { info, success, warning, error }

/// Widget visual para mostrar un badge (etiqueta de estado)
class CustomBadge extends StatelessWidget {
  final String text;
  final BadgeVariant variant;

  const CustomBadge({
    Key? key,
    required this.text,
    this.variant = BadgeVariant.info,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final Color bgColor;
    final Color textColor;

    // 🎨 Colores según la variante
    switch (variant) {
      case BadgeVariant.info:
        bgColor = Colors.blue.shade600;
        textColor = Colors.white;
        break;
      case BadgeVariant.success:
        bgColor = Colors.green.shade600;
        textColor = Colors.white;
        break;
      case BadgeVariant.warning:
        bgColor = Colors.orange.shade600;
        textColor = Colors.white;
        break;
      case BadgeVariant.error:
        bgColor = Colors.red.shade600;
        textColor = Colors.white;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 6.0),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20.0),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: textColor,
          fontWeight: FontWeight.bold,
          fontSize: 14,
        ),
      ),
    );
  }
}
