import 'package:flutter/material.dart';

import '../widgets/section_container.dart';


class TechSection extends StatelessWidget {
  const TechSection({super.key});

  @override
  Widget build(BuildContext context) {
    final techs = [
      'Flutter',
      'Dart',
      'Java',
      'Python',
      'Git',
      'SQL',
    ];

    return Section(
      title: 'Tecnologías',
      child: Wrap(
        spacing: 12,
        runSpacing: 12,
        alignment: WrapAlignment.center,
        children: techs
            .map(
              (t) => Chip(label: Text(t)),
        )
            .toList(),
      ),
    );
  }
}
