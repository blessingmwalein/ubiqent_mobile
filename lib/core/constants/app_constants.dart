class AppConstants {
  // App Info
  static const String appName = 'UbiQ Entertainment';
  static const String appVersion = '1.0.0';
  
  // Pagination
  static const int defaultPageSize = 20;
  static const int maxPageSize = 50;
  
  // Profile Limits
  static const int maxProfiles = 5;
  static const int minPinLength = 4;
  static const int maxPinLength = 6;
  
  // Maturity Ratings
  static const List<String> maturityRatings = ['all', 'pg', 'pg13', 'r', 'adult'];
  
  // Content Types
  static const String contentTypeMovie = 'movie';
  static const String contentTypeShow = 'show';
  
  // Video Quality Options
  static const List<String> videoQualities = ['360p', '480p', '720p', '1080p', 'auto'];
  
  // Playback Settings
  static const int playbackProgressInterval = 10; // seconds
  static const double continueWatchingThreshold = 0.05; // 5%
  static const double completedThreshold = 0.90; // 90%
  
  // Cache Duration
  static const Duration cacheDuration = Duration(hours: 24);
  static const Duration tokenRefreshDuration = Duration(minutes: 55);
  
  // Timeouts
  static const Duration connectionTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
  
  // Social Login Providers
  static const String providerGoogle = 'google';
  static const String providerFacebook = 'facebook';
  static const String providerApple = 'apple';
  
  // User Roles
  static const String roleCustomer = 'customer';
  static const String roleProvider = 'provider';
  static const String roleAdmin = 'admin';
  
  // Subscription Status
  static const String subscriptionActive = 'active';
  static const String subscriptionCancelled = 'cancelled';
  static const String subscriptionExpired = 'expired';
  
  // Device Types
  static const String deviceTypeMobile = 'mobile';
  static const String deviceTypeTablet = 'tablet';
  static const String deviceTypeTV = 'tv';
  static const String deviceTypeDesktop = 'desktop';
  
  // Image Placeholders
  static const String placeholderPoster = 'assets/images/placeholder_poster.png';
  static const String placeholderBackdrop = 'assets/images/placeholder_backdrop.png';
  static const String placeholderAvatar = 'assets/images/placeholder_avatar.png';
  
  // Animation Durations
  static const Duration shortAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 300);
  static const Duration longAnimation = Duration(milliseconds: 500);
}
