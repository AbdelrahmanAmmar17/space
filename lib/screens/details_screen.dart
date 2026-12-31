import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_3d_controller/flutter_3d_controller.dart';

import '../models/planet.dart';
import '../widgets/header_bar.dart';

/// Screen Two: 3D model and facts for the planet passed as route argument.
class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key});

  static const route = '/details';

  @override
  Widget build(BuildContext context) {
    final planet = ModalRoute.of(context)!.settings.arguments! as Planet;
    final text = Theme.of(context).textTheme;

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            HeaderBar(
              title: planet.name,
              subtitle: planet.headline,
              subtitleAlignment: Alignment.centerLeft,
              showBack: true,
            ),
            SizedBox(height: 300, child: _PlanetModel(planet: planet)),
            SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('About', style: text.titleLarge),
                    const SizedBox(height: 8),
                    Text(planet.about, style: text.bodyLarge),
                    const SizedBox(height: 16),
                    for (final fact in planet.facts.entries)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Text(
                          '${fact.key} : ${fact.value}',
                          style: text.bodyLarge
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PlanetModel extends StatefulWidget {
  const _PlanetModel({required this.planet});

  final Planet planet;

  @override
  State<_PlanetModel> createState() => _PlanetModelState();
}

class _PlanetModelState extends State<_PlanetModel> {
  final _controller = Flutter3DController();
  late final Future<bool> _hasModel = _checkModel();

  Future<bool> _checkModel() async {
    try {
      final manifest = await AssetManifest.loadFromAssetBundle(
        DefaultAssetBundle.of(context),
      );
      return manifest.listAssets().contains(widget.planet.model);
    } catch (_) {
      return false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<bool>(
      future: _hasModel,
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.data!) {
          return Flutter3DViewer(
            controller: _controller,
            src: widget.planet.model,
          );
        }
        // Fallback until the .glb file is added.
        return Image.asset(
          widget.planet.image,
          errorBuilder: (context, error, stack) => Center(
            child: Text('Add ${widget.planet.model}'),
          ),
        );
      },
    );
  }
}
