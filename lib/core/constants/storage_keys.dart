class StorageKeys {
  // Auth Keys
  static const String accessToken = 'access_token';
  static const String refreshToken = 'refresh_token';
  static const String tokenExpiry = 'token_expiry';
  static const String isLoggedIn = 'is_logged_in';
  
  // User Keys
  static const String userId = 'user_id';
  static const String userEmail = 'user_email';
  static const String userName = 'user_name';
  static const String userRole = 'user_role';
  static const String userAvatar = 'user_avatar';
  static const String accountData = 'account_data';
  
  // Profile Keys
  static const String currentProfileId = 'current_profile_id';
  static const String currentProfileName = 'current_profile_name';
  static const String profilesList = 'profiles_list';
  
  // Onboarding Keys
  static const String onboardingCompleted = 'onboarding_completed';
  static const String selectedInterests = 'selected_interests';
  
  // Device Keys
  static const String deviceId = 'device_id';
  static const String deviceName = 'device_name';
  static const String deviceType = 'device_type';
  static const String deviceVerified = 'device_verified';
  
  // Settings Keys
  static const String themeMode = 'theme_mode';
  static const String language = 'language';
  static const String autoPlayNext = 'auto_play_next';
  static const String videoQuality = 'video_quality';
  static const String subtitlesEnabled = 'subtitles_enabled';
  static const String subtitlesLanguage = 'subtitles_language';
  static const String downloadQuality = 'download_quality';
  
  // Cache Keys
  static const String cachedContent = 'cached_content';
  static const String cachedCategories = 'cached_categories';
  static const String cachedInterests = 'cached_interests';
  static const String lastCacheUpdate = 'last_cache_update';
  
  // Playback Keys
  static const String lastPlaybackPosition = 'last_playback_position_';
  static const String playbackHistory = 'playback_history';
  
  // App State Keys
  static const String firstLaunch = 'first_launch';
  static const String appVersion = 'app_version';
  static const String lastUpdateCheck = 'last_update_check';
}
