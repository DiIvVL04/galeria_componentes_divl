import 'package:flutter/material.dart';

/// Enum para definir las variantes del card
enum CardVariant { elevated, outlined, filled }

/// Widget visual para tarjetas personalizadas
class CustomCard extends StatelessWidget {
  final Widget child;
  final CardVariant variant;
  final double? width;
  final double? height;
  final EdgeInsetsGeometry? padding;

  const CustomCard({
    Key? key,
    required this.child,
    this.variant = CardVariant.elevated,
    this.width,
    this.height,
    this.padding,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    switch (variant) {
      case CardVariant.elevated:
        return _buildElevated();
      case CardVariant.outlined:
        return _buildOutlined();
      case CardVariant.filled:
        return _buildFilled();
    }
  }

  /// 🎨 Card con sombra (elevated)
  Widget _buildElevated() {
    return Container(
      width: width ?? double.infinity,
      height: height,
      padding: padding ?? const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.0),
        boxShadow: const [
          BoxShadow(
            color: Colors.black26,
            offset: Offset(0, 3),
            blurRadius: 6,
          ),
        ],
      ),
      child: child,
    );
  }

  /// 🎨 Card con borde visible (outlined)
  Widget _buildOutlined() {
    return Container(
      width: width ?? double.infinity,
      height: height,
      padding: padding ?? const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(
          color: Colors.grey.shade400,
          width: 1.5,
        ),
      ),
      child: child,
    );
  }

  /// 🎨 Card con color de fondo (filled)
  Widget _buildFilled() {
    return Container(
      width: width ?? double.infinity,
      height: height,
      padding: padding ?? const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: child,
    );
  }
}
