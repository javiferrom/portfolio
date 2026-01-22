import 'package:flutter/material.dart';

import '../widgets/section_container.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Section(
      title: 'Contacto',
      child: Column(
        children: const [
          Text('📧 email@ejemplo.com'),
          SizedBox(height: 8),
          Text('GitHub · LinkedIn'),
        ],
      ),
    );
  }
}
