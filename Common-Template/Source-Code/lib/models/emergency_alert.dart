import 'package:material_ui/material_ui.dart';

enum AlertSeverity {
  critical,
  warning,
  advisory,
  info;

  String get label {
    switch (this) {
      case AlertSeverity.critical:
        return 'Critical';
      case AlertSeverity.warning:
        return 'Warning';
      case AlertSeverity.advisory:
        return 'Advisory';
      case AlertSeverity.info:
        return 'Info';
    }
  }

  Color get color {
    switch (this) {
      case AlertSeverity.critical:
        return const Color(0xFFDC2626);
      case AlertSeverity.warning:
        return const Color(0xFFEA580C);
      case AlertSeverity.advisory:
        return const Color(0xFFD97706);
      case AlertSeverity.info:
        return const Color(0xFF0D9488);
    }
  }
}

class EmergencyAlert {
  const EmergencyAlert({
    required this.id,
    required this.title,
    required this.description,
    required this.severity,
    required this.source,
    required this.timestamp,
    this.area = 'Local Region',
    this.isDemo = true,
  });

  final String id;
  final String title;
  final String description;
  final AlertSeverity severity;
  final String source;
  final DateTime timestamp;
  final String area;
  final bool isDemo;

  String get formattedTimestamp {
    final y = timestamp.year;
    final m = timestamp.month.toString().padLeft(2, '0');
    final d = timestamp.day.toString().padLeft(2, '0');
    final hh = timestamp.hour.toString().padLeft(2, '0');
    final mm = timestamp.minute.toString().padLeft(2, '0');
    return '$y-$m-$d $hh:$mm';
  }

  /// Clearly labeled demonstration alerts modeled on official agency formats
  /// (IMD, NDMA, local fire/rescue authorities).
  static final List<EmergencyAlert> demoAlerts = [
    EmergencyAlert(
      id: 'alert_1',
      title: 'Heavy Rainfall & Flash Flood Watch',
      description:
          'Avoid low-lying roads and underpasses. Keep emergency kits and waterproof documents ready.',
      severity: AlertSeverity.warning,
      source: 'IMD / NDMA (Demo)',
      timestamp: DateTime(2026, 12, 30, 18, 30),
      area: 'Coastal & Urban Zones',
      isDemo: true,
    ),
    EmergencyAlert(
      id: 'alert_2',
      title: 'Heatwave Advisory',
      description:
          'Stay hydrated and limit outdoor activity between 11 AM and 4 PM.',
      severity: AlertSeverity.advisory,
      source: 'IMD Bulletin (Demo)',
      timestamp: DateTime(2026, 12, 30, 14, 0),
      area: 'Inland Districts',
      isDemo: true,
    ),
    EmergencyAlert(
      id: 'alert_3',
      title: 'Scheduled Power Maintenance',
      description:
          'Charge power banks and emergency flashlights ahead of the planned outage window.',
      severity: AlertSeverity.info,
      source: 'Local Utility (Demo)',
      timestamp: DateTime(2026, 12, 30, 9, 15),
      area: 'Sector 4',
      isDemo: true,
    ),
    EmergencyAlert(
      id: 'alert_4',
      title: 'Severe Cyclone Warning Drill',
      description:
          'Practice moving to interior rooms and verify family SMS check-in plans.',
      severity: AlertSeverity.critical,
      source: 'NDMA Mock Drill (Demo)',
      timestamp: DateTime(2026, 12, 29, 20, 45),
      area: 'All Zones',
      isDemo: true,
    ),
  ];
}
