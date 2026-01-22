import 'package:flutter/material.dart';

import '../widgets/section_container.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Section(
      title: 'Sobre mí',
      child: Text(
        'Aquí va un resumen profesional sacado de tu CV. '
            'Breve, claro y orientado a impacto.',
        textAlign: TextAlign.center,
      ),
    );
  }
}
