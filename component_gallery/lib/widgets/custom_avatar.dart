import 'package:flutter/material.dart';

/// Enum para definir la forma del avatar
enum AvatarVariant { circular, rounded, square }

/// Widget visual para mostrar un avatar personalizado
class CustomAvatar extends StatelessWidget {
  final String? imageUrl;
  final String? initials;
  final AvatarVariant variant;
  final double size;
  final Color? backgroundColor;

  const CustomAvatar({
    Key? key,
    this.imageUrl,
    this.initials,
    this.variant = AvatarVariant.circular,
    this.size = 64.0,
    this.backgroundColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    switch (variant) {
      case AvatarVariant.circular:
        return _buildCircular();
      case AvatarVariant.rounded:
        return _buildRounded();
      case AvatarVariant.square:
        return _buildSquare();
    }
  }

  /// 🟢 Avatar circular
  Widget _buildCircular() {
    return ClipOval(
      child: _buildContent(
        shape: BoxShape.circle,
        borderRadius: null,
      ),
    );
  }

  /// 🟡 Avatar cuadrado con esquinas redondeadas
  Widget _buildRounded() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(size * 0.25),
      child: _buildContent(
        shape: BoxShape.rectangle,
        borderRadius: BorderRadius.circular(size * 0.25),
      ),
    );
  }

  /// 🔵 Avatar cuadrado sin bordes redondeados
  Widget _buildSquare() {
    return _buildContent(
      shape: BoxShape.rectangle,
      borderRadius: null,
    );
  }

  /// 🔧 Contenido común de todos los avatares
  Widget _buildContent({
    required BoxShape shape,
    BorderRadius? borderRadius,
  }) {
    final bgColor = backgroundColor ?? Colors.grey.shade300;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: bgColor,
        shape: shape,
        borderRadius: borderRadius,
      ),
      child: imageUrl != null && imageUrl!.isNotEmpty
          ? Image.network(
              imageUrl!,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => _buildInitials(),
            )
          : _buildInitials(),
    );
  }

  /// 🔤 Iniciales centradas (si no hay imagen)
  Widget _buildInitials() {
    return Center(
      child: Text(
        initials != null && initials!.isNotEmpty ? initials!.toUpperCase() : "?",
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
    );
  }
}
