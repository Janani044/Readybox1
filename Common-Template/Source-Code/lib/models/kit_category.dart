import 'package:material_ui/material_ui.dart';

class KitCategory {
  const KitCategory({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.icon,
    required this.packedCount,
    required this.totalCount,
    required this.accentColor,
  });

  final String id;
  final String name;
  final String subtitle;
  final IconData icon;
  final int packedCount;
  final int totalCount;
  final Color accentColor;

  double get progress => totalCount == 0 ? 0 : packedCount / totalCount;

  static const List<KitCategory> defaults = [
    KitCategory(
      id: 'food',
      name: 'Food',
      subtitle: 'Non-perishable meals & snacks',
      icon: Icons.restaurant_outlined,
      packedCount: 4,
      totalCount: 6,
      accentColor: Color(0xFF0D9488),
    ),
    KitCategory(
      id: 'water',
      name: 'Water',
      subtitle: 'Drinking supply & purifiers',
      icon: Icons.water_drop_outlined,
      packedCount: 3,
      totalCount: 4,
      accentColor: Color(0xFF0284C7),
    ),
    KitCategory(
      id: 'first_aid',
      name: 'First Aid',
      subtitle: 'Bandages, meds & trauma kit',
      icon: Icons.medical_services_outlined,
      packedCount: 5,
      totalCount: 6,
      accentColor: Color(0xFFDC2626),
    ),
    KitCategory(
      id: 'documents',
      name: 'Documents',
      subtitle: 'IDs, insurance & copies',
      icon: Icons.folder_outlined,
      packedCount: 2,
      totalCount: 3,
      accentColor: Color(0xFF0B1F3A),
    ),
    KitCategory(
      id: 'communication',
      name: 'Communication',
      subtitle: 'Radio, power bank & contacts',
      icon: Icons.radio_outlined,
      packedCount: 1,
      totalCount: 2,
      accentColor: Color(0xFF1D4ED8),
    ),
    KitCategory(
      id: 'clothing',
      name: 'Clothing',
      subtitle: 'Warm layers, rain gear & boots',
      icon: Icons.checkroom_outlined,
      packedCount: 1,
      totalCount: 2,
      accentColor: Color(0xFF0F766E),
    ),
    KitCategory(
      id: 'hygiene',
      name: 'Hygiene',
      subtitle: 'Sanitizer, wipes & toiletries',
      icon: Icons.clean_hands_outlined,
      packedCount: 1,
      totalCount: 2,
      accentColor: Color(0xFF14B8A6),
    ),
  ];
}
