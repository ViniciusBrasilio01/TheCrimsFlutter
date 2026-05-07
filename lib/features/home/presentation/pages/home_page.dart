import 'package:flutter/material.dart';
import 'package:the_crims/core/constants/app_assets.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // Background Image with +2px width overflow
          const _BackgroundLayer(),
        ],
      ),
    );
  }
}

class _BackgroundLayer extends StatelessWidget {
  const _BackgroundLayer();

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: OverflowBox(
        minWidth: 0.0,
        minHeight: 0.0,
        maxWidth: double.infinity,
        maxHeight: double.infinity,
        child: Image.asset(
          AppAssets.background,
          fit: BoxFit.cover,
          width: MediaQuery.of(context).size.width + 4,
          height: MediaQuery.of(context).size.height,
          alignment: Alignment.center,
          errorBuilder: (context, error, stackTrace) =>
              const SizedBox.expand(child: DecoratedBox(decoration: BoxDecoration(color: Colors.black))),
        ),
      ),
    );
  }
}
