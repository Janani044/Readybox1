import 'package:material_ui/material_ui.dart';

import '../services/settings_service.dart';
import '../theme/app_theme.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({
    super.key,
    this.initialSettings = const AppSettings(),
    this.service,
    this.onThemeChanged,
  });

  final AppSettings initialSettings;
  final SettingsService? service;
  final ValueChanged<bool>? onThemeChanged;

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late AppSettings _settings;

  @override
  void initState() {
    super.initState();
    _settings = widget.initialSettings;
  }

  Future<void> _update(AppSettings next) async {
    setState(() => _settings = next);
    await widget.service?.save(next);
  }

  void _showPrivacyPolicy() {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Privacy Policy'),
        content: const Text(
          'ReadyBox stores your preparedness data securely in your account. '
          'Sensitive document numbers are masked by default and never shared with third parties.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showAbout() {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('About ReadyBox'),
        content: const Text(
          'ReadyBox v1.0.0\n\nBe Prepared, Stay Safe.\n\n'
          'Your all-in-one companion for emergency kits, disaster safety guides, first aid, and family plans.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.surfaceLight,
      appBar: AppBar(
        title: const Text(
          'Settings',
          style: TextStyle(fontWeight: FontWeight.w800, color: AppTheme.navy),
        ),
        backgroundColor: AppTheme.white,
        elevation: 0,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text(
              'Appearance',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: AppTheme.navy,
              ),
            ),
            const SizedBox(height: 10),
            _SettingsCard(
              child: SwitchListTile(
                key: const Key('toggle_dark_mode'),
                title: const Text('Dark Mode'),
                subtitle: Text(
                  _settings.isDarkMode ? 'Dark theme active' : 'Light theme active',
                ),
                secondary: Icon(
                  _settings.isDarkMode
                      ? Icons.dark_mode_outlined
                      : Icons.light_mode_outlined,
                  color: AppTheme.teal,
                ),
                value: _settings.isDarkMode,
                activeThumbColor: AppTheme.teal,
                onChanged: (value) {
                  _update(_settings.copyWith(isDarkMode: value));
                  widget.onThemeChanged?.call(value);
                },
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Notifications',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: AppTheme.navy,
              ),
            ),
            const SizedBox(height: 10),
            _SettingsCard(
              child: Column(
                children: [
                  SwitchListTile(
                    key: const Key('toggle_kit_reminders'),
                    title: const Text('Kit Review Reminders'),
                    value: _settings.kitReminders,
                    activeThumbColor: AppTheme.teal,
                    onChanged: (v) =>
                        _update(_settings.copyWith(kitReminders: v)),
                  ),
                  const Divider(height: 1),
                  SwitchListTile(
                    key: const Key('toggle_alert_notifications'),
                    title: const Text('Emergency Alerts'),
                    value: _settings.alertNotifications,
                    activeThumbColor: AppTheme.teal,
                    onChanged: (v) =>
                        _update(_settings.copyWith(alertNotifications: v)),
                  ),
                  const Divider(height: 1),
                  SwitchListTile(
                    key: const Key('toggle_expiry_reminders'),
                    title: const Text('Document Expiry Reminders'),
                    value: _settings.expiryReminders,
                    activeThumbColor: AppTheme.teal,
                    onChanged: (v) =>
                        _update(_settings.copyWith(expiryReminders: v)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Information',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: AppTheme.navy,
              ),
            ),
            const SizedBox(height: 10),
            _SettingsCard(
              child: Column(
                children: [
                  ListTile(
                    key: const Key('privacy_policy_tile'),
                    leading: const Icon(
                      Icons.privacy_tip_outlined,
                      color: AppTheme.navy,
                    ),
                    title: const Text('Privacy Policy'),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: _showPrivacyPolicy,
                  ),
                  const Divider(height: 1),
                  ListTile(
                    key: const Key('about_readybox_tile'),
                    leading: const Icon(
                      Icons.info_outline,
                      color: AppTheme.navy,
                    ),
                    title: const Text('About ReadyBox'),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: _showAbout,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SettingsCard extends StatelessWidget {
  const _SettingsCard({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppTheme.white,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: const BorderSide(color: Color(0xFFE2E8F0)),
      ),
      child: child,
    );
  }
}
