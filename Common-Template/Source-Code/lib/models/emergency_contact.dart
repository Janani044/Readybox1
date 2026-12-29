import 'package:material_ui/material_ui.dart';

class EmergencyContact {
  const EmergencyContact({
    required this.id,
    required this.name,
    required this.number,
    required this.role,
    this.icon = Icons.phone_in_talk_rounded,
    this.accentColor = const Color(0xFF0D9488),
    this.isOfficial = false,
  });

  final String id;
  final String name;
  final String number;
  final String role;
  final IconData icon;
  final Color accentColor;
  final bool isOfficial;

  static const List<EmergencyContact> officialDefaults = [
    EmergencyContact(
      id: '112',
      name: 'National Emergency',
      number: '112',
      role: 'Unified emergency response',
      icon: Icons.sos_rounded,
      accentColor: Color(0xFFDC2626),
      isOfficial: true,
    ),
    EmergencyContact(
      id: '108',
      name: 'Ambulance',
      number: '108',
      role: 'Medical emergency & rescue',
      icon: Icons.medical_services_outlined,
      accentColor: Color(0xFF0D9488),
      isOfficial: true,
    ),
    EmergencyContact(
      id: '101',
      name: 'Fire Service',
      number: '101',
      role: 'Fire & hazardous rescue',
      icon: Icons.local_fire_department_outlined,
      accentColor: Color(0xFFEA580C),
      isOfficial: true,
    ),
    EmergencyContact(
      id: '100',
      name: 'Police',
      number: '100',
      role: 'Law enforcement & safety',
      icon: Icons.local_police_outlined,
      accentColor: Color(0xFF0B1F3A),
      isOfficial: true,
    ),
  ];
}
