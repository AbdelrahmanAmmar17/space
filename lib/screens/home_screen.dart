import 'package:flutter/material.dart';

import '../models/planet.dart';
import '../widgets/action_button.dart';
import '../widgets/header_bar.dart';
import '../widgets/primary_button.dart';
import 'details_screen.dart';

/// Screen One: swipe or use the arrows to pick a planet.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  static const route = '/home';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Open on Earth, as in the design.
  int _index = planets.indexWhere((p) => p.name == 'Earth');
  late final PageController _controller = PageController(initialPage: _index);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _goTo(int page) {
    if (page < 0 || page >= planets.length) return;
    _controller.animateToPage(
      page,
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final planet = planets[_index];

    return Scaffold(
      body: Column(
        children: [
          const HeaderBar(
            title: 'Explore',
            subtitle: 'Which planet\nwould you like to explore?',
            subtitleAlignment: Alignment.bottomLeft,
          ),
          Expanded(
            child: PageView.builder(
              controller: _controller,
              itemCount: planets.length,
              onPageChanged: (i) => setState(() => _index = i),
              itemBuilder: (context, i) => Padding(
                padding: const EdgeInsets.all(16),
                child: Image.asset(
                  planets[i].image,
                  fit: BoxFit.contain,
                  semanticLabel: planets[i].name,
                  errorBuilder: (context, error, stack) => Center(
                    child: Text('Add ${planets[i].image}'),
                  ),
                ),
              ),
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              child: Column(
                children: [
                  Row(
                    children: [
                      ActionButton(
                        icon: Icons.arrow_back,
                        label: 'Previous planet',
                        onPressed: () => _goTo(_index - 1),
                      ),
                      Expanded(
                        child: Text(
                          planet.name,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                      ),
                      ActionButton(
                        icon: Icons.arrow_forward,
                        label: 'Next planet',
                        onPressed: () => _goTo(_index + 1),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),
                  PrimaryButton(
                    title: 'Explore ${planet.name}',
                    onPressed: () => Navigator.pushNamed(
                      context,
                      DetailsScreen.route,
                      arguments: planet,
                    ),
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
