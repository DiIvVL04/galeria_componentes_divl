import 'package:flutter/material.dart';

enum ProgressVariant { linear, circular, custom }

class CustomProgress extends StatelessWidget {
  final double? value;
  final ProgressVariant variant;
  final Color? color;
  final Color? backgroundColor;
  final double? size;

  const CustomProgress({
    super.key,
    this.value,
    this.variant = ProgressVariant.linear,
    this.color,
    this.backgroundColor,
    this.size,
  });

  @override
  Widget build(BuildContext context) {
    final Color activeColor = color ?? Theme.of(context).colorScheme.primary;
    final Color bgColor = backgroundColor ?? Colors.grey.shade300;

    switch (variant) {
      case ProgressVariant.linear:
        return LinearProgressIndicator(
          value: value,
          color: activeColor,
          backgroundColor: bgColor,
          minHeight: size ?? 6,
          borderRadius: BorderRadius.circular(8),
        );

      case ProgressVariant.circular:
        return SizedBox(
          width: size ?? 48,
          height: size ?? 48,
          child: CircularProgressIndicator(
            value: value,
            color: activeColor,
            backgroundColor: bgColor,
            strokeWidth: 5,
          ),
        );

      case ProgressVariant.custom:
        // Diseño creativo: círculo con un contorno degradado animado
        return SizedBox(
          width: size ?? 60,
          height: size ?? 60,
          child: Stack(
            alignment: Alignment.center,
            children: [
              CircularProgressIndicator(
                value: value,
                strokeWidth: 6,
                valueColor: AlwaysStoppedAnimation(
                  activeColor.withOpacity(0.8),
                ),
                backgroundColor: bgColor,
              ),
              Icon(
                Icons.hourglass_bottom,
                color: activeColor,
                size: (size ?? 60) / 2.5,
              ),
            ],
          ),
        );
    }
  }
}
