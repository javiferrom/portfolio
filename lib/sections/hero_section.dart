import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 100, horizontal: 24),
      child: Column(
        children: [
          Text(
            'Javier Fernández',
            style: Theme.of(context).textTheme.displayMedium,
            textAlign: TextAlign.center,
          )
              .animate()
              .fadeIn(duration: 600.ms)
              .slideY(begin: 0.2),
          const SizedBox(height: 16),
          Text(
            'Desarrollador de Software',
            style: Theme.of(context).textTheme.titleLarge,
          )
              .animate(delay: 200.ms)
              .fadeIn()
              .slideY(begin: 0.2),
        ],
      ),
    );
  }
}
