class StorageKeys {
  // Auth keys
  static const String isLoggedIn = 'is_logged_in';
  static const String userId = 'user_id';
  static const String userEmail = 'user_email';
  static const String userName = 'user_name';
  static const String userPassword = 'user_password'; // Encrypted

  // Settings keys
  static const String darkMode = 'dark_mode';
  static const String notifications = 'notifications_enabled';
  static const String language = 'app_language';

  // Data keys
  static const String guides = 'disaster_guides';
  static const String contacts = 'emergency_contacts';
  static const String checklists = 'emergency_checklists';
  static const String completedChecklists = 'completed_checklists';

  // Onboarding
  static const String hasSeenOnboarding = 'has_seen_onboarding';
}