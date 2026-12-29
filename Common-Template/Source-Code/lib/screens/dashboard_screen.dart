import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({
    super.key,
    this.userName = 'ReadyBox User',
    this.preparednessPercent = 0.68,
    this.packedItems = 17,
    this.totalItems = 25,
    this.onCalculate,
    this.onQuickAction,
    this.onEmergencyShortcut,
  });

  final String userName;
  final double preparednessPercent;
  final int packedItems;
  final int totalItems;
  final VoidCallback? onCalculate;
  final ValueChanged<String>? onQuickAction;
  final ValueChanged<String>? onEmergencyShortcut;

  @override
  Widget build(BuildContext context) {
    final percentLabel = '${(preparednessPercent * 100).round()}%';

    return Scaffold(
      backgroundColor: AppTheme.surfaceLight,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 720),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _WelcomeHeader(userName: userName),
                  const SizedBox(height: 18),
                  _PreparednessCard(
                    progress: preparednessPercent,
                    percentLabel: percentLabel,
                    packedItems: packedItems,
                    totalItems: totalItems,
                    onReviewKit: onCalculate,
                  ),
                  const SizedBox(height: 22),
                  const Text(
                    'Quick Actions',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.navy,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _QuickActionsGrid(
                    onAction: (action) {
                      if (onQuickAction != null) {
                        onQuickAction!(action);
                      } else if (action == 'Emergency Kit' &&
                          onCalculate != null) {
                        onCalculate!();
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('$action selected')),
                        );
                      }
                    },
                  ),
                  const SizedBox(height: 22),
                  const Text(
                    'Emergency Shortcuts',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.navy,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _EmergencyShortcutTile(
                    key: const Key('shortcut_call_emergency'),
                    icon: Icons.phone_in_talk_rounded,
                    iconBg: const Color(0xFFFEE2E2),
                    iconColor: const Color(0xFFDC2626),
                    title: 'Call Emergency Services',
                    subtitle: 'Immediate dispatch · 911 / local SOS',
                    onTap: () => _handleShortcut(
                      context,
                      'Call Emergency Services',
                    ),
                  ),
                  const SizedBox(height: 10),
                  _EmergencyShortcutTile(
                    key: const Key('shortcut_first_aid'),
                    icon: Icons.medical_services_outlined,
                    iconBg: const Color(0xFFCCFBF1),
                    iconColor: AppTheme.teal,
                    title: 'First Aid Quick Guide',
                    subtitle: 'Step-by-step response instructions',
                    onTap: () => _handleShortcut(
                      context,
                      'First Aid Quick Guide',
                    ),
                  ),
                  const SizedBox(height: 10),
                  _EmergencyShortcutTile(
                    key: const Key('shortcut_shelters'),
                    icon: Icons.location_on_outlined,
                    iconBg: const Color(0xFFE0E7FF),
                    iconColor: AppTheme.navy,
                    title: 'Nearby Safe Shelters',
                    subtitle: 'Locate open evacuation centers',
                    onTap: () => _handleShortcut(
                      context,
                      'Nearby Safe Shelters',
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _handleShortcut(BuildContext context, String label) {
    if (onEmergencyShortcut != null) {
      onEmergencyShortcut!(label);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('$label opened')),
      );
    }
  }
}

class _WelcomeHeader extends StatelessWidget {
  const _WelcomeHeader({required this.userName});

  final String userName;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppTheme.navy, AppTheme.navyLight, AppTheme.teal],
        ),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0x26FFFFFF),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0x40FFFFFF)),
            ),
            child: const Icon(
              Icons.inventory_2_rounded,
              color: AppTheme.white,
              size: 28,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Welcome back,',
                  style: TextStyle(
                    fontSize: 13,
                    color: Color(0xD9FFFFFF),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  userName,
                  key: const Key('dashboard_welcome_name'),
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: AppTheme.white,
                  ),
                ),
              ],
            ),
          ),
          const Icon(
            Icons.notifications_none_rounded,
            color: AppTheme.white,
          ),
        ],
      ),
    );
  }
}

class _PreparednessCard extends StatelessWidget {
  const _PreparednessCard({
    required this.progress,
    required this.percentLabel,
    required this.packedItems,
    required this.totalItems,
    this.onReviewKit,
  });

  final double progress;
  final String percentLabel;
  final int packedItems;
  final int totalItems;
  final VoidCallback? onReviewKit;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Preparedness Progress',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.navy,
                  ),
                ),
              ),
              Text(
                percentLabel,
                key: const Key('preparedness_percent'),
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: AppTheme.teal,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(99),
            child: LinearProgressIndicator(
              value: progress.clamp(0.0, 1.0),
              minHeight: 10,
              backgroundColor: const Color(0xFFE2E8F0),
              valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.teal),
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 12,
            runSpacing: 8,
            children: [
              Text(
                '$packedItems of $totalItems essential items packed',
                style: const TextStyle(
                  fontSize: 13,
                  color: Color(0xFF475569),
                ),
              ),
              TextButton(
                onPressed: onReviewKit,
                style: TextButton.styleFrom(
                  foregroundColor: AppTheme.navy,
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                ),
                child: const Text(
                  'Review kit →',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _QuickActionsGrid extends StatelessWidget {
  const _QuickActionsGrid({required this.onAction});

  final ValueChanged<String> onAction;

  @override
  Widget build(BuildContext context) {
    const items = [
      (Icons.backpack_outlined, 'Emergency Kit'),
      (Icons.checklist_rounded, 'Checklist'),
      (Icons.warning_amber_rounded, 'Alerts'),
      (Icons.contacts_outlined, 'Contacts'),
    ];

    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: 1.9,
      children: items
          .map(
            (item) => InkWell(
              onTap: () => onAction(item.$2),
              borderRadius: BorderRadius.circular(18),
              child: Ink(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppTheme.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: const Color(0xFFCCFBF1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(item.$1, color: AppTheme.teal, size: 22),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        item.$2,
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          color: AppTheme.navy,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          )
          .toList(),
    );
  }
}

class _EmergencyShortcutTile extends StatelessWidget {
  const _EmergencyShortcutTile({
    super.key,
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppTheme.white,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: const Color(0xFFE2E8F0)),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: iconBg,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: iconColor, size: 24),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.navy,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        fontSize: 13,
                        color: Color(0xFF475569),
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right_rounded, color: Color(0xFF94A3B8)),
            ],
          ),
        ),
      ),
    );
  }
}
