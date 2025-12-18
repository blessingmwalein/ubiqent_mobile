import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_spacing.dart';

class AppTextStyles {
  // Font Family (matching web app)
  static const String fontFamily = 'Inter';

  // Hero Titles (Landing/Browse Hero)
  static TextStyle hero({Color? color}) => TextStyle(
        fontFamily: fontFamily,
        fontSize: AppSpacing.fontSize5Xl, // 48px base
        fontWeight: FontWeight.w800, // Extrabold
        color: color ?? AppColors.textPrimary,
        height: 1.1,
        letterSpacing: -0.5,
      );

  static TextStyle heroLarge({Color? color}) => TextStyle(
        fontFamily: fontFamily,
        fontSize: AppSpacing.fontSize7Xl, // 72px
        fontWeight: FontWeight.w800,
        color: color ?? AppColors.textPrimary,
        height: 1.1,
        letterSpacing: -1.0,
      );

  // Page Titles
  static TextStyle pageTitle({Color? color}) => TextStyle(
        fontFamily: fontFamily,
        fontSize: AppSpacing.fontSize4Xl, // 36px
        fontWeight: FontWeight.w700, // Bold
        color: color ?? AppColors.textPrimary,
        height: 1.2,
      );

  static TextStyle pageTitleLarge({Color? color}) => TextStyle(
        fontFamily: fontFamily,
        fontSize: AppSpacing.fontSize6Xl, // 60px
        fontWeight: FontWeight.w700,
        color: color ?? AppColors.textPrimary,
        height: 1.2,
      );

  // Section Titles
  static TextStyle sectionTitle({Color? color}) => TextStyle(
        fontFamily: fontFamily,
        fontSize: AppSpacing.fontSize2Xl, // 24px
        fontWeight: FontWeight.w700,
        color: color ?? AppColors.textPrimary,
        height: 1.3,
      );

  static TextStyle sectionTitleLarge({Color? color}) => TextStyle(
        fontFamily: fontFamily,
        fontSize: AppSpacing.fontSize4Xl, // 36px
        fontWeight: FontWeight.w700,
        color: color ?? AppColors.textPrimary,
        height: 1.3,
      );

  // Content Row Titles
  static TextStyle contentRowTitle({Color? color}) => TextStyle(
        fontFamily: fontFamily,
        fontSize: AppSpacing.fontSizeXl, // 20px
        fontWeight: FontWeight.w700,
        color: color ?? AppColors.textPrimary,
        height: 1.4,
      );

  static TextStyle contentRowTitleLarge({Color? color}) => TextStyle(
        fontFamily: fontFamily,
        fontSize: AppSpacing.fontSize2Xl, // 24px
        fontWeight: FontWeight.w700,
        color: color ?? AppColors.textPrimary,
        height: 1.4,
      );

  // Card Titles
  static TextStyle cardTitle({Color? color}) => TextStyle(
        fontFamily: fontFamily,
        fontSize: AppSpacing.fontSizeSm, // 14px
        fontWeight: FontWeight.w700,
        color: color ?? AppColors.textPrimary,
        height: 1.3,
      );

  static TextStyle cardTitleLarge({Color? color}) => TextStyle(
        fontFamily: fontFamily,
        fontSize: AppSpacing.fontSizeBase, // 16px
        fontWeight: FontWeight.w700,
        color: color ?? AppColors.textPrimary,
        height: 1.3,
      );

  // Body Text
  static TextStyle body({Color? color}) => TextStyle(
        fontFamily: fontFamily,
        fontSize: AppSpacing.fontSizeBase, // 16px
        fontWeight: FontWeight.w400,
        color: color ?? AppColors.textSecondary,
        height: 1.5,
      );

  static TextStyle bodyLarge({Color? color}) => TextStyle(
        fontFamily: fontFamily,
        fontSize: AppSpacing.fontSizeXl, // 20px
        fontWeight: FontWeight.w400,
        color: color ?? AppColors.textSecondary,
        height: 1.6,
      );

  static TextStyle bodyMedium({Color? color}) => TextStyle(
        fontFamily: fontFamily,
        fontSize: AppSpacing.fontSizeBase, // 16px
        fontWeight: FontWeight.w500,
        color: color ?? AppColors.textSecondary,
        height: 1.5,
      );

  // Small Text
  static TextStyle small({Color? color}) => TextStyle(
        fontFamily: fontFamily,
        fontSize: AppSpacing.fontSizeSm, // 14px
        fontWeight: FontWeight.w400,
        color: color ?? AppColors.textTertiary,
        height: 1.4,
      );

  static TextStyle smallMedium({Color? color}) => TextStyle(
        fontFamily: fontFamily,
        fontSize: AppSpacing.fontSizeSm, // 14px
        fontWeight: FontWeight.w500,
        color: color ?? AppColors.textTertiary,
        height: 1.4,
      );

  // Extra Small Text
  static TextStyle extraSmall({Color? color}) => TextStyle(
        fontFamily: fontFamily,
        fontSize: AppSpacing.fontSizeXs, // 12px
        fontWeight: FontWeight.w400,
        color: color ?? AppColors.textMuted,
        height: 1.3,
      );

  static TextStyle extraSmallMedium({Color? color}) => TextStyle(
        fontFamily: fontFamily,
        fontSize: AppSpacing.fontSizeXs, // 12px
        fontWeight: FontWeight.w500,
        color: color ?? AppColors.textMuted,
        height: 1.3,
      );

  static TextStyle extraSmallBold({Color? color}) => TextStyle(
        fontFamily: fontFamily,
        fontSize: AppSpacing.fontSizeXs, // 12px
        fontWeight: FontWeight.w700,
        color: color ?? AppColors.textMuted,
        height: 1.3,
      );

  // Button Text
  static TextStyle button({Color? color}) => TextStyle(
        fontFamily: fontFamily,
        fontSize: AppSpacing.fontSizeBase, // 16px
        fontWeight: FontWeight.w600, // Semibold
        color: color ?? AppColors.textPrimary,
        height: 1.0,
        letterSpacing: 0.2,
      );

  static TextStyle buttonSmall({Color? color}) => TextStyle(
        fontFamily: fontFamily,
        fontSize: AppSpacing.fontSizeSm, // 14px
        fontWeight: FontWeight.w600,
        color: color ?? AppColors.textPrimary,
        height: 1.0,
        letterSpacing: 0.2,
      );

  static TextStyle buttonLarge({Color? color}) => TextStyle(
        fontFamily: fontFamily,
        fontSize: AppSpacing.fontSizeLg, // 18px
        fontWeight: FontWeight.w700, // Bold
        color: color ?? AppColors.textPrimary,
        height: 1.0,
        letterSpacing: 0.3,
      );

  // Label Text
  static TextStyle label({Color? color}) => TextStyle(
        fontFamily: fontFamily,
        fontSize: AppSpacing.fontSizeSm, // 14px
        fontWeight: FontWeight.w500,
        color: color ?? AppColors.textSecondary,
        height: 1.4,
      );

  static TextStyle labelSmall({Color? color}) => TextStyle(
        fontFamily: fontFamily,
        fontSize: AppSpacing.fontSizeXs, // 12px
        fontWeight: FontWeight.w500,
        color: color ?? AppColors.textMuted,
        height: 1.3,
      );

  // Badge Text
  static TextStyle badge({Color? color}) => TextStyle(
        fontFamily: fontFamily,
        fontSize: AppSpacing.fontSizeXs, // 12px
        fontWeight: FontWeight.w700,
        color: color ?? AppColors.textPrimary,
        height: 1.0,
        letterSpacing: 0.5,
      );

  static TextStyle badgeSmall({Color? color}) => TextStyle(
        fontFamily: fontFamily,
        fontSize: 10.0,
        fontWeight: FontWeight.w700,
        color: color ?? AppColors.textPrimary,
        height: 1.0,
        letterSpacing: 0.5,
      );

  // Gradient Text Helper
  static TextStyle withGradient(TextStyle style, Gradient gradient) {
    return style.copyWith(
      foreground: Paint()
        ..shader = gradient.createShader(
          const Rect.fromLTWH(0, 0, 200, 70),
        ),
    );
  }
}
