import 'package:shared_preferences/shared_preferences.dart';

class AppSettings {
  const AppSettings({
    this.isDarkMode = false,
    this.kitReminders = true,
    this.alertNotifications = true,
    this.expiryReminders = true,
  });

  final bool isDarkMode;
  final bool kitReminders;
  final bool alertNotifications;
  final bool expiryReminders;

  AppSettings copyWith({
    bool? isDarkMode,
    bool? kitReminders,
    bool? alertNotifications,
    bool? expiryReminders,
  }) =>
      AppSettings(
        isDarkMode: isDarkMode ?? this.isDarkMode,
        kitReminders: kitReminders ?? this.kitReminders,
        alertNotifications: alertNotifications ?? this.alertNotifications,
        expiryReminders: expiryReminders ?? this.expiryReminders,
      );
}

class SettingsService {
  static const _kDarkMode = 'settings_dark_mode';
  static const _kKitReminders = 'settings_kit_reminders';
  static const _kAlertNotifications = 'settings_alert_notifications';
  static const _kExpiryReminders = 'settings_expiry_reminders';

  Future<AppSettings> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return AppSettings(
        isDarkMode: prefs.getBool(_kDarkMode) ?? false,
        kitReminders: prefs.getBool(_kKitReminders) ?? true,
        alertNotifications: prefs.getBool(_kAlertNotifications) ?? true,
        expiryReminders: prefs.getBool(_kExpiryReminders) ?? true,
      );
    } catch (_) {
      return const AppSettings();
    }
  }

  Future<void> save(AppSettings settings) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_kDarkMode, settings.isDarkMode);
      await prefs.setBool(_kKitReminders, settings.kitReminders);
      await prefs.setBool(_kAlertNotifications, settings.alertNotifications);
      await prefs.setBool(_kExpiryReminders, settings.expiryReminders);
    } catch (_) {
      // Non-fatal in test/uninitialized environments.
    }
  }
}
