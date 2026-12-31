import 'package:flutter/material.dart';

import 'core/theme.dart';
import 'screens/details_screen.dart';
import 'screens/home_screen.dart';
import 'screens/start_screen.dart';

void main() => runApp(const SpaceApp());

class SpaceApp extends StatelessWidget {
  const SpaceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Space App',
      theme: appTheme(),
      initialRoute: StartScreen.route,
      routes: {
        StartScreen.route: (_) => const StartScreen(),
        HomeScreen.route: (_) => const HomeScreen(),
        DetailsScreen.route: (_) => const DetailsScreen(),
      },
    );
  }
}
