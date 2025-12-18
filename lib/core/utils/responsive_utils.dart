import 'package:flutter/material.dart';
import '../theme/app_spacing.dart';

class ResponsiveUtils {
  static bool isMobile(BuildContext context) {
    return MediaQuery.of(context).size.width < AppSpacing.breakpointMd;
  }

  static bool isTablet(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return width >= AppSpacing.breakpointMd && width < AppSpacing.breakpointLg;
  }

  static bool isDesktop(BuildContext context) {
    return MediaQuery.of(context).size.width >= AppSpacing.breakpointLg;
  }

  static bool isSmallMobile(BuildContext context) {
    return MediaQuery.of(context).size.width < AppSpacing.breakpointSm;
  }

  static bool isLargeDesktop(BuildContext context) {
    return MediaQuery.of(context).size.width >= AppSpacing.breakpointXl;
  }

  // Get responsive value based on screen size
  static T responsive<T>(
    BuildContext context, {
    required T mobile,
    T? tablet,
    T? desktop,
  }) {
    if (isDesktop(context) && desktop != null) {
      return desktop;
    } else if (isTablet(context) && tablet != null) {
      return tablet;
    }
    return mobile;
  }

  // Get responsive font size
  static double fontSize(
    BuildContext context, {
    required double mobile,
    double? tablet,
    double? desktop,
  }) {
    return responsive(
      context,
      mobile: mobile,
      tablet: tablet,
      desktop: desktop,
    );
  }

  // Get responsive spacing
  static double spacing(
    BuildContext context, {
    required double mobile,
    double? tablet,
    double? desktop,
  }) {
    return responsive(
      context,
      mobile: mobile,
      tablet: tablet,
      desktop: desktop,
    );
  }

  // Get responsive padding
  static EdgeInsets padding(
    BuildContext context, {
    required EdgeInsets mobile,
    EdgeInsets? tablet,
    EdgeInsets? desktop,
  }) {
    return responsive(
      context,
      mobile: mobile,
      tablet: tablet,
      desktop: desktop,
    );
  }

  // Get container padding (matching web app)
  static EdgeInsets containerPadding(BuildContext context) {
    if (isDesktop(context)) {
      return const EdgeInsets.symmetric(horizontal: AppSpacing.space8);
    } else if (isTablet(context)) {
      return const EdgeInsets.symmetric(horizontal: AppSpacing.space6);
    }
    return const EdgeInsets.symmetric(horizontal: AppSpacing.space4);
  }

  // Get content card aspect ratio
  static double cardAspectRatio(BuildContext context) {
    return isMobile(context) ? 3 / 4 : 16 / 9;
  }

  // Get content card width percentage
  static double cardWidthPercentage(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    
    if (width >= AppSpacing.breakpointXl) {
      return 0.19; // 19% on xl screens
    } else if (width >= AppSpacing.breakpointLg) {
      return 0.24; // 24% on lg screens
    } else if (width >= AppSpacing.breakpointMd) {
      return 0.32; // 32% on md screens
    } else if (width >= AppSpacing.breakpointSm) {
      return 0.48; // 48% on sm screens
    } else if (width >= AppSpacing.breakpointXs) {
      return 0.36; // 36% on xs screens
    }
    return 0.38; // 38% on mobile
  }

  // Check if device is touch-enabled (for hover effects)
  static bool isTouchDevice(BuildContext context) {
    // In Flutter, we assume mobile/tablet are touch devices
    return isMobile(context) || isTablet(context);
  }

  // Get safe area padding
  static EdgeInsets safeAreaPadding(BuildContext context) {
    return MediaQuery.of(context).padding;
  }

  // Get screen width
  static double screenWidth(BuildContext context) {
    return MediaQuery.of(context).size.width;
  }

  // Get screen height
  static double screenHeight(BuildContext context) {
    return MediaQuery.of(context).size.height;
  }

  // Get hero section height (matching web app)
  static double heroHeight(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    
    if (isDesktop(context)) {
      return height * 0.85; // 85vh on desktop
    } else if (isTablet(context)) {
      return height * 0.80; // 80vh on tablet
    } else if (isSmallMobile(context)) {
      return height * 0.60; // 60vh on small mobile
    }
    return height * 0.70; // 70vh on mobile
  }
}
