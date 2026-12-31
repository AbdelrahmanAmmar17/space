import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../core/theme.dart';
import '../widgets/primary_button.dart';
import 'home_screen.dart';

/// Screen Zero: full-screen image, title, button.
class StartScreen extends StatelessWidget {
  const StartScreen({super.key});

  static const route = '/';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            'assets/images/splash.png',
            fit: BoxFit.cover,
            alignment: Alignment.centerLeft,
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Explore\nThe\nUniverse',
                  style: GoogleFonts.inter(
                    fontSize: 48,
                    height: 1.2,
                    fontWeight: FontWeight.bold,
                    color: AppColors.white,
                  ),
                ),
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Align(
                alignment: Alignment.bottomCenter,
                child: PrimaryButton(
                  title: 'Explore',
                  onPressed: () => Navigator.pushReplacementNamed(
                    context,
                    HomeScreen.route,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
