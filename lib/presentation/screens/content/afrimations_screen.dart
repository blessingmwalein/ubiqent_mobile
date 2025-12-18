import 'package:flutter/material.dart';
import 'content_type_screen.dart';

class AfrimationsScreen extends StatelessWidget {
  const AfrimationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const ContentTypeScreen(
      contentType: 'afrimation',
      title: 'Afrimations',
    );
  }
}
