import 'package:flutter/material.dart';
import 'content_type_screen.dart';

class ShowsScreen extends StatelessWidget {
  const ShowsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const ContentTypeScreen(
      contentType: 'show',
      title: 'TV Shows',
    );
  }
}
