class DocumentRecord {
  const DocumentRecord({
    required this.id,
    required this.title,
    required this.category,
    required this.referenceNumber,
    this.expiryDate,
    this.reminderEnabled = true,
  });

  final String id;
  final String title;
  final String category;
  final String referenceNumber;
  final DateTime? expiryDate;
  final bool reminderEnabled;

  /// Masks all but the last 4 characters to protect sensitive information.
  String get maskedReference {
    if (referenceNumber.length <= 4) return '••••';
    final tail = referenceNumber.substring(referenceNumber.length - 4);
    return '•••• $tail';
  }

  bool isExpiredAt(DateTime now) =>
      expiryDate != null && expiryDate!.isBefore(now);

  bool isExpiringSoonAt(DateTime now) {
    if (expiryDate == null || isExpiredAt(now)) return false;
    return expiryDate!.difference(now).inDays <= 30;
  }

  DocumentRecord copyWith({
    bool? reminderEnabled,
  }) =>
      DocumentRecord(
        id: id,
        title: title,
        category: category,
        referenceNumber: referenceNumber,
        expiryDate: expiryDate,
        reminderEnabled: reminderEnabled ?? this.reminderEnabled,
      );

  static const List<String> categories = [
    'All',
    'Identity',
    'Insurance',
    'Medical',
    'Property',
    'Financial',
  ];

  static final List<DocumentRecord> defaults = [
    DocumentRecord(
      id: 'doc_passport',
      title: 'Passport',
      category: 'Identity',
      referenceNumber: 'K9876543',
      expiryDate: DateTime(2028, 8, 15),
    ),
    DocumentRecord(
      id: 'doc_health',
      title: 'Health Insurance Policy',
      category: 'Insurance',
      referenceNumber: 'POL-4455-8821',
      expiryDate: DateTime(2027, 1, 20),
    ),
    DocumentRecord(
      id: 'doc_medical',
      title: 'Emergency Medical Summary',
      category: 'Medical',
      referenceNumber: 'MED-102938',
    ),
  ];
}
