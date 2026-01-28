import 'package:flutter/material.dart';
import '../theme/infinity_colors.dart';

class InfinityScaffold extends StatelessWidget {
  final Widget body;
  final PreferredSizeWidget? appBar;
  final Widget? bottomNavigationBar;
  final Widget? floatingActionButton;

  const InfinityScaffold({
    super.key,
    required this.body,
    this.appBar,
    this.bottomNavigationBar,
    this.floatingActionButton,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true, // Allow content (bg) to go behind standard appbar
      backgroundColor: InfinityColors.surface, // Fallback
      appBar: appBar,
      bottomNavigationBar: bottomNavigationBar,
      floatingActionButton: floatingActionButton,
      body: Stack(
        children: [
          // Background Texture
          Positioned.fill(
            child: Opacity(
              opacity: 0.1, // Subtle texture
              child: Image.asset(
                'assets/marble.jpg',
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => const ColoredBox(color: InfinityColors.surface),
              ),
            ),
          ),
          // Main Content
          // We do NOT wraps in SafeArea here to allow Hero images to touch edges.
          // The child 'body' is responsible for safe areas.
          Positioned.fill(child: body),
        ],
      ),
    );
  }
}
