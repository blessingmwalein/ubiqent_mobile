import 'package:flutter/material.dart';

class AppColors {
  // Brand Colors (from web app - exact match)
  static const Color brandBlue = Color(0xFF4B9EF9); // hsl(217, 91%, 60%)
  static const Color brandPurple = Color(0xFF7B4FE8); // hsl(263, 90%, 51%)
  static const Color brandLight = Color(0xFF6BAEF9); // hsl(217, 91%, 70%)

  // Primary Colors
  static const Color primary = brandBlue;
  static const Color primaryDark = Color(0xFF2563EB);
  static const Color primaryLight = brandLight;

  // Blue Scale (Tailwind blue-950 to blue-100)
  static const Color blue950 = Color(0xFF172554);
  static const Color blue900 = Color(0xFF1E3A8A);
  static const Color blue800 = Color(0xFF1E40AF);
  static const Color blue700 = Color(0xFF1D4ED8);
  static const Color blue600 = Color(0xFF2563EB);
  static const Color blue500 = Color(0xFF3B82F6);
  static const Color blue400 = Color(0xFF60A5FA);
  static const Color blue300 = Color(0xFF93C5FD);
  static const Color blue200 = Color(0xFFBFDBFE);
  static const Color blue100 = Color(0xFFDBEAFE);

  // Purple Scale
  static const Color purple600 = Color(0xFF7B4FE8);
  static const Color purple500 = Color(0xFF8B5CF6);
  static const Color purple400 = Color(0xFFA78BFA);

  // Slate Scale (for profiles page)
  static const Color slate950 = Color(0xFF020617);
  static const Color slate900 = Color(0xFF0F172A);
  static const Color slate800 = Color(0xFF1E293B);
  static const Color slate700 = Color(0xFF334155);

  // Background Colors
  static const Color backgroundDark = Color(0xFF000000); // Black
  static const Color background = blue950;
  static const Color surfaceDark = Color(0xFF1F1F1F);
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color inputColor = Color(0xFF1E293B); // slate-800 for input backgrounds

  // Text Colors
  static const Color textPrimary = Color(0xFFFFFFFF); // White
  static const Color textSecondary = blue100; // Blue-100
  static const Color textTertiary = blue200; // Blue-200
  static const Color textMuted = blue300; // Blue-300
  static const Color textDark = Color(0xFF000000);

  // Accent Colors
  static const Color accent = brandPurple;
  static const Color accentLight = purple400;
  static const Color success = Color(0xFF10B981); // Green
  static const Color warning = Color(0xFFF59E0B); // Amber
  static const Color error = Color(0xFFEF4444); // Red
  static const Color info = brandBlue;

  // Neutral Colors
  static const Color grey50 = Color(0xFFFAFAFA);
  static const Color grey100 = Color(0xFFF5F5F5);
  static const Color grey200 = Color(0xFFEEEEEE);
  static const Color grey300 = Color(0xFFE0E0E0);
  static const Color grey400 = Color(0xFFBDBDBD);
  static const Color grey500 = Color(0xFF9E9E9E);
  static const Color grey600 = Color(0xFF4B5563);
  static const Color grey700 = Color(0xFF374151);
  static const Color grey800 = Color(0xFF1F2937);
  static const Color grey900 = Color(0xFF212121);

  // Overlay Colors
  static const Color overlay = Color(0xCC000000); // black/80
  static const Color overlayLight = Color(0x66000000); // black/40
  static const Color overlayMedium = Color(0x99000000); // black/60
  static const Color overlayDark = Color(0xF2000000); // black/95

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [brandBlue, brandPurple],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  static const LinearGradient backgroundGradient = LinearGradient(
    colors: [blue950, blue900, backgroundDark],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient headerGradient = LinearGradient(
    colors: [blue950, Color(0xE6172554), Colors.transparent],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient cardOverlayGradient = LinearGradient(
    colors: [Color(0xF2000000), Color(0x99000000), Colors.transparent],
    begin: Alignment.bottomCenter,
    end: Alignment.topCenter,
  );

  static const LinearGradient cardOverlayGradientMobile = LinearGradient(
    colors: [backgroundDark, Color(0x33000000), Colors.transparent],
    begin: Alignment.bottomCenter,
    end: Alignment.topCenter,
  );

  static const LinearGradient profilesGradient = LinearGradient(
    colors: [slate950, blue950, slate900],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Shimmer Colors
  static const Color shimmerBase = Color(0xFF2A2A2A);
  static const Color shimmerHighlight = Color(0xFF3A3A3A);
}
