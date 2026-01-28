import 'package:flutter/material.dart';
import '../theme/infinity_colors.dart';
import '../theme/infinity_typography.dart';

enum InfinityButtonStyle { primary, secondary, outline }

class InfinityButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final InfinityButtonStyle style;
  final IconData? icon;
  final bool fullWidth;

  const InfinityButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.style = InfinityButtonStyle.primary,
    this.icon,
    this.fullWidth = false,
  });

  @override
  Widget build(BuildContext context) {
    // Base shape
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(30), // Pill shape is very premium
    );

    final padding = const EdgeInsets.symmetric(horizontal: 24, vertical: 16);

    Widget buttonContent = Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (icon != null) ...[
          Icon(icon, size: 20),
          const SizedBox(width: 8),
        ],
        Text(label, style: style == InfinityButtonStyle.outline ? InfinityTypography.button.copyWith(color: InfinityColors.ink) : InfinityTypography.button),
      ],
    );

    if (fullWidth) {
      buttonContent = SizedBox(width: double.infinity, child: buttonContent);
    }

    switch (style) {
      case InfinityButtonStyle.primary:
        return ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: InfinityColors.ink, // Black luxury button
            foregroundColor: InfinityColors.champagne, // Gold text/icon
            elevation: 0,
            shape: shape,
            padding: padding,
          ),
          child: buttonContent,
        );
      case InfinityButtonStyle.secondary:
        return ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: InfinityColors.champagne, // Gold button
            foregroundColor: Colors.white,
            elevation: 0,
            shape: shape,
            padding: padding,
          ),
          child: buttonContent,
        );
      case InfinityButtonStyle.outline:
        return OutlinedButton(
          onPressed: onPressed,
          style: OutlinedButton.styleFrom(
            side: const BorderSide(color: InfinityColors.ink, width: 1.5),
            foregroundColor: InfinityColors.ink,
            shape: shape,
            padding: padding,
          ),
          child: buttonContent,
        );
    }
  }
}
