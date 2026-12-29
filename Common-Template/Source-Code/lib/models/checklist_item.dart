class ChecklistItem {
  const ChecklistItem({
    required this.id,
    required this.name,
    required this.category,
    required this.quantity,
    this.unit = 'pcs',
    this.isPacked = false,
  });

  final String id;
  final String name;
  final String category;
  final int quantity;
  final String unit;
  final bool isPacked;

  ChecklistItem copyWith({
    String? id,
    String? name,
    String? category,
    int? quantity,
    String? unit,
    bool? isPacked,
  }) {
    return ChecklistItem(
      id: id ?? this.id,
      name: name ?? this.name,
      category: category ?? this.category,
      quantity: quantity ?? this.quantity,
      unit: unit ?? this.unit,
      isPacked: isPacked ?? this.isPacked,
    );
  }

  Map<String, dynamic> toMap() => {
        'id': id,
        'name': name,
        'category': category,
        'quantity': quantity,
        'unit': unit,
        'isPacked': isPacked,
      };

  factory ChecklistItem.fromMap(Map<String, dynamic> map) {
    return ChecklistItem(
      id: map['id'] as String? ?? '',
      name: map['name'] as String? ?? '',
      category: map['category'] as String? ?? 'General',
      quantity: (map['quantity'] as num?)?.toInt() ?? 1,
      unit: map['unit'] as String? ?? 'pcs',
      isPacked: map['isPacked'] as bool? ?? false,
    );
  }

  static const List<ChecklistItem> defaults = [
    ChecklistItem(
      id: 'water_gallons',
      name: 'Drinking Water',
      category: 'Water',
      quantity: 3,
      unit: 'gal',
      isPacked: true,
    ),
    ChecklistItem(
      id: 'canned_food',
      name: 'Non-perishable Canned Food',
      category: 'Food',
      quantity: 6,
      unit: 'cans',
    ),
    ChecklistItem(
      id: 'first_aid_kit',
      name: 'First Aid Kit',
      category: 'First Aid',
      quantity: 1,
      unit: 'kit',
      isPacked: true,
    ),
    ChecklistItem(
      id: 'flashlight',
      name: 'Flashlight & Extra Batteries',
      category: 'Communication',
      quantity: 2,
      unit: 'pcs',
    ),
    ChecklistItem(
      id: 'id_copies',
      name: 'Waterproof Document Copies',
      category: 'Documents',
      quantity: 1,
      unit: 'set',
    ),
    ChecklistItem(
      id: 'warm_blanket',
      name: 'Thermal Blankets',
      category: 'Clothing',
      quantity: 2,
      unit: 'pcs',
    ),
    ChecklistItem(
      id: 'sanitizer',
      name: 'Hand Sanitizer & Wipes',
      category: 'Hygiene',
      quantity: 2,
      unit: 'bottles',
    ),
  ];
}
