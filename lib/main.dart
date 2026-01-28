import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'core/theme/infinity_theme.dart';
import 'features/landing/presentation/pages/landing_page.dart';

void main() {
  runApp(const InfinityApp());
}

class InfinityApp extends StatelessWidget {
  const InfinityApp({super.key});

  @override
  Widget build(BuildContext context) {
    final router = GoRouter(
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => const LandingPage(),
        ),
      ],
    );

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Infinity Beauty House',
      theme: InfinityTheme.lightTheme,
      routerConfig: router,
    );
  }
}
