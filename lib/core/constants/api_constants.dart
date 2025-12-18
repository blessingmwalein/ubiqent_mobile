class ApiConstants {
  // Base URL - Update this with your actual API URL
  static const String baseUrl = 'https://ubiqent.globalfortuneint.com';
  static const String apiVersion = '/api';
  
  // Auth Endpoints
  static const String login = '$apiVersion/auth/login';
  static const String register = '$apiVersion/auth/register';
  static const String socialLogin = '$apiVersion/auth/login/social';
  static const String logout = '$apiVersion/auth/logout';
  static const String me = '$apiVersion/auth/me';
  static const String forgotPassword = '$apiVersion/auth/forgot-password';
  static const String resetPassword = '$apiVersion/auth/reset-password';
  
  // Profile Endpoints
  static const String profiles = '$apiVersion/profiles';
  static String profileDetail(String uuid) => '$profiles/$uuid';
  static String switchProfile(String uuid) => '$profiles/$uuid/switch';
  static String profileStatistics(String uuid) => '$profiles/$uuid/statistics';
  
  // Content Endpoints
  static const String content = '$apiVersion/content';
  static const String featured = '$content/featured';
  static const String trending = '$content/trending';
  static const String search = '$content/search';
  static const String mostViewed = '$content/most-viewed';
  static const String recentlyAdded = '$content/recently-added';
  static const String newReleases = '$content/new-releases';
  static const String recommendations = '$content/recommendations';
  static String contentDetail(String id) => '$content/$id';
  static String similarContent(String id) => '$content/$id/similar';
  static String byCategory(String categoryId) => '$content/category/$categoryId';
  static String byGenre(String slug) => '$content/genre/$slug';
  // Content by type uses query parameter: /content?type=movie
  static String contentByType(String type) => '$content?type=$type';
  
  // Shows & Episodes Endpoints
  static const String shows = '$apiVersion/shows';
  static String showDetail(String uuid) => '$shows/$uuid';
  static String showSeasons(String uuid) => '$shows/$uuid/seasons';
  static String showSeason(String showUuid, int seasonNumber) => 
      '$shows/$showUuid/seasons/$seasonNumber';
  static String episodeDetail(String uuid) => '$apiVersion/episodes/$uuid';
  static String nextEpisode(String uuid) => '$apiVersion/episodes/$uuid/next';
  
  // Categories
  static const String categories = '$apiVersion/categories';
  
  // Interests
  static const String interests = '$apiVersion/interests';
  
  // Onboarding Endpoints
  static const String onboardingComplete = '$apiVersion/onboarding/complete';
  static const String onboardingInterests = '$apiVersion/onboarding/interests';
  static const String onboardingProgress = '$apiVersion/onboarding/progress';
  
  // Device Management Endpoints
  static const String devices = '$apiVersion/devices';
  static const String deviceRegister = '$devices/register';
  static const String deviceVerify = '$devices/verify';
  static const String deviceLogout = '$devices/logout';
  static const String deviceLogoutAll = '$devices/logout-all';
  static const String deviceStatistics = '$devices/statistics';
  static String deviceDelete(String uuid) => '$devices/$uuid';
  
  // Playback Endpoints
  static const String playbackToken = '$apiVersion/playback/token';
  static String playbackStream(String token) => '$apiVersion/playback/stream/$token';
  static String playbackValidate(String token) => '$apiVersion/playback/validate/$token';
  static String playbackHls(String token) => '$apiVersion/playback/hls/$token';
  static String playbackQualities(String contentId) => '$apiVersion/playback/qualities/$contentId';
  static String playbackTracks(String contentId) => '$apiVersion/playback/tracks/$contentId';
  static const String playbackProgress = '$apiVersion/playback/progress';
  static String playbackResume(String contentId, String profileId) => 
      '$apiVersion/playback/resume/$contentId/$profileId';
  static const String playbackError = '$apiVersion/playback/error';
  
  // Continue Watching Endpoints
  static const String continueWatching = '$apiVersion/continue-watching';
  static const String continueWatchingComplete = '$continueWatching/complete';
  static const String continueWatchingRemove = '$continueWatching';
  static const String recentlyWatched = '$apiVersion/recently-watched';
  
  // Watch History Endpoints
  static const String watchHistoryContinue = '$apiVersion/watch-history/continue';
  static const String watchHistoryRecent = '$apiVersion/watch-history/recent';
  static const String watchHistoryProgress = '$apiVersion/watch-history/progress';
  
  // Favorites Endpoints
  static const String favorites = '$apiVersion/favorites';
  static String favoriteToggle(String contentId) => '$favorites/$contentId/toggle';
  
  // Subscription Endpoints
  static const String subscriptions = '$apiVersion/subscriptions';
  static const String subscriptionCancel = '$subscriptions/cancel';
  static const String subscriptionRenew = '$subscriptions/renew';
  
  // Package Endpoints
  static const String packages = '$apiVersion/packages';
  static String packageDetail(String id) => '$packages/$id';
  
  // Payment Endpoints
  static const String paymentHistory = '$apiVersion/payments/history';
  static String paymentDetail(String id) => '$apiVersion/payments/$id';
}
