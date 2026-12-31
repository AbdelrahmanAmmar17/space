import 'package:flutter/material.dart';

import '../core/theme.dart';
import 'action_button.dart';

/// Stacked app bar: image, gradient, top-center title, left-aligned subtitle.
class HeaderBar extends StatelessWidget {
  const HeaderBar({
    super.key,
    required this.title,
    required this.subtitle,
    required this.subtitleAlignment,
    this.showBack = false,
  });

  final String title;
  final String subtitle;
  final Alignment subtitleAlignment;
  final bool showBack;

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.titleLarge;
    final topInset = MediaQuery.paddingOf(context).top;

    return SizedBox(
      height: topInset + 200,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            'assets/images/header.png',
            fit: BoxFit.cover,
            alignment: Alignment.bottomCenter,
          ),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0x660E0E0E), AppColors.black],
              ),
            ),
          ),
          SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Stack(
                children: [
                  Positioned(
                    top: 8,
                    left: 0,
                    right: 0,
                    height: 44,
                    child: Center(child: Text(title, style: style)),
                  ),
                  if (showBack)
                    Positioned(
                      top: 8,
                      left: 0,
                      child: ActionButton(
                        icon: Icons.arrow_back,
                        label: 'Back',
                        onPressed: () => Navigator.pop(context),
                      ),
                    ),
                  Align(
                    alignment: subtitleAlignment,
                    child: Text(subtitle, style: style),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
