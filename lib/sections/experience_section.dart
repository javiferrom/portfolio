import 'package:flutter/material.dart';

import '../widgets/section_container.dart';

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Section(
      title: 'Experiencia',
      child: Column(
        children: const [
          ListTile(
            title: Text('Empresa / Proyecto'),
            subtitle: Text('Descripción breve de responsabilidades'),
          ),
        ],
      ),
    );
  }
}

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Section(
      title: 'Proyectos',
      child: Column(
        children: const [
          ListTile(
            title: Text('Proyecto destacado'),
            subtitle: Text('Tecnologías + objetivo'),
          ),
        ],
      ),
    );
  }
}
