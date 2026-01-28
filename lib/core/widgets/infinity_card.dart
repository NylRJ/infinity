import 'package:flutter/material.dart';
import '../theme/infinity_colors.dart';

class InfinityCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onTap;

  const InfinityCard({
    super.key,
    required this.child,
    this.padding,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        decoration: BoxDecoration(
          color: InfinityColors.glass(0.85), // Glass-like background
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: InfinityColors.champagne.withOpacity(0.15)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 12,
              offset: const Offset(0, 4),
            )
          ],
        ),
        padding: padding ?? const EdgeInsets.all(24),
        child: child,
      ),
    );
  }
}
