import 'package:flutter/material.dart';

enum InputVariant { standard, outlined, filled }

class CustomInput extends StatelessWidget {
  final String hintText;
  final InputVariant variant;
  final IconData? prefixIcon;
  final bool obscureText;
  final TextEditingController? controller;
  final String? labelText;

  const CustomInput({
    super.key,
    required this.hintText,
    this.variant = InputVariant.standard,
    this.prefixIcon,
    this.obscureText = false,
    this.controller,
    this.labelText,
  });

  @override
  Widget build(BuildContext context) {
    InputBorder border;
    InputBorder focusedBorder;
    Color fillColor;
    bool filled;

    switch (variant) {
      case InputVariant.standard:
        border = const UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.grey),
        );
        focusedBorder = const UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.blue, width: 2),
        );
        fillColor = Colors.transparent;
        filled = false;
        break;

      case InputVariant.outlined:
        border = OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Colors.grey),
        );
        focusedBorder = OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Colors.blue, width: 2),
        );
        fillColor = Colors.transparent;
        filled = false;
        break;

      case InputVariant.filled:
        border = OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        );
        focusedBorder = OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Colors.blue),
        );
        fillColor = Colors.blue.shade50;
        filled = true;
        break;
    }

    return TextField(
      controller: controller,
      obscureText: obscureText,
      decoration: InputDecoration(
        hintText: hintText,
        labelText: labelText,
        prefixIcon: prefixIcon != null ? Icon(prefixIcon) : null,
        filled: filled,
        fillColor: fillColor,
        border: border,
        focusedBorder: focusedBorder,
        contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
      ),
    );
  }
}
