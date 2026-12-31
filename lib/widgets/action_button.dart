import 'package:flutter/material.dart';

import '../core/theme.dart';

/// Circular red elevated button with a white 22px icon.
class ActionButton extends StatelessWidget {
  const ActionButton({
    super.key,
    required this.icon,
    required this.label,
    required this.onPressed,
  });

  final IconData icon;
  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: label,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.red,
          foregroundColor: AppColors.white,
          elevation: 0,
          shape: const CircleBorder(),
          padding: const EdgeInsets.all(10),
          minimumSize: const Size.square(44),
        ),
        child: Icon(icon, size: 22),
      ),
    );
  }
}
