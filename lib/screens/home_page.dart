import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:portfolio/sections/about_section.dart';
import 'package:portfolio/sections/contact_section.dart';
import 'package:portfolio/sections/experience_section.dart';
import 'package:portfolio/sections/hero_section.dart';
import 'package:portfolio/sections/projects_section.dart';
import 'package:portfolio/sections/tech_section.dart';

import '../sections/hero_section.dart';

class HomePage extends StatelessWidget {
  final bool isDarkMode;
  final VoidCallback onThemeChanged;

  const HomePage({
    super.key,
    required this.isDarkMode,
    required this.onThemeChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 20, top: 10),
            child: IconButton(
              icon: AnimatedSwitcher(
                duration: const Duration(milliseconds: 500),
                transitionBuilder: (Widget child, Animation<double> animation) {
                  return RotationTransition(
                    turns: animation,
                    child: FadeTransition(opacity: animation, child: child),
                  );
                },
                child: Icon(
                  isDarkMode ? Icons.nightlight_round_rounded : Icons.sunny,
                  key: ValueKey<bool>(isDarkMode),
                  color: isDarkMode ? Colors.white : Colors.orange,
                  size: 28,
                ),
              ),
              onPressed: onThemeChanged,
            ),
          ),
        ],
      ),
      extendBodyBehindAppBar: true,
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              children: [
                const HeroSection().animate().fadeIn(duration: 800.ms).slideY(begin: 0.2, end: 0),
                const AboutSection().animate().fadeIn(delay: 200.ms).slideX(begin: -0.1),
                const TechSection().animate().fadeIn(delay: 400.ms).scale(begin: const Offset(0.9, 0.9)),
                const ExperienceSection().animate().fadeIn(delay: 600.ms),
                const ProjectsSection().animate().fadeIn(delay: 800.ms),
                const ContactSection().animate().fadeIn(delay: 1000.ms),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
