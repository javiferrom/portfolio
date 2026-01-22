import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class Section extends StatelessWidget {
  final String title;
  final Widget child;

  const Section({
    super.key,
    required this.title,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 64, horizontal: 24),
      child: Column(
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 24),
          child,
        ],
      ),
    ).animate().fadeIn().slideY(begin: 0.1);
  }
}
