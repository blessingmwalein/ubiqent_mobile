import 'package:flutter/material.dart';

class AvatarGradients {
  static const List<List<Color>> gradients = [
    [Color(0xFF667EEA), Color(0xFF764BA2)],
    [Color(0xFFF093FB), Color(0xFFF5576C)],
    [Color(0xFF4FACFE), Color(0xFF00F2FE)],
    [Color(0xFF43E97B), Color(0xFF38F9D7)],
    [Color(0xFFFA709A), Color(0xFFFEE140)],
    [Color(0xFF30CFD0), Color(0xFF330867)],
    [Color(0xFFFFECD2), Color(0xFFFCB69F)],
    [Color(0xFFFF9A9E), Color(0xFFFECFEF)],
  ];

  static LinearGradient getGradient(int index) {
    final colors = gradients[index % gradients.length];
    return LinearGradient(
      colors: colors,
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    );
  }

  static String getGradientString(int index) {
    final colors = gradients[index % gradients.length];
    return 'linear-gradient(135deg, #${colors[0].value.toRadixString(16).substring(2)} 0%, #${colors[1].value.toRadixString(16).substring(2)} 100%)';
  }
}
