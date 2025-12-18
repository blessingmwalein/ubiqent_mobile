import 'package:flutter/material.dart';
import 'content_type_screen.dart';

class RealEstateScreen extends StatelessWidget {
  const RealEstateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const ContentTypeScreen(
      contentType: 'real_estate',
      title: 'Real Estate',
    );
  }
}
