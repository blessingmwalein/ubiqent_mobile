import 'package:flutter/material.dart';
import 'content_type_screen.dart';

class SkitsScreen extends StatelessWidget {
  const SkitsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const ContentTypeScreen(
      contentType: 'skit',
      title: 'Skits',
    );
  }
}
