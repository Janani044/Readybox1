import 'package:material_ui/material_ui.dart';

import '../models/document_record.dart';
import '../theme/app_theme.dart';

class DocumentManagerScreen extends StatefulWidget {
  const DocumentManagerScreen({
    super.key,
    this.initialDocuments,
  });

  final List<DocumentRecord>? initialDocuments;

  @override
  State<DocumentManagerScreen> createState() => _DocumentManagerScreenState();
}

class _DocumentManagerScreenState extends State<DocumentManagerScreen> {
  late List<DocumentRecord> _documents;
  String _selectedCategory = 'All';
  final Set<String> _revealedIds = {};

  @override
  void initState() {
    super.initState();
    _documents = List<DocumentRecord>.from(
      widget.initialDocuments ?? DocumentRecord.defaults,
    );
  }

  List<DocumentRecord> get _filtered => _selectedCategory == 'All'
      ? _documents
      : _documents.where((d) => d.category == _selectedCategory).toList();

  void _toggleReveal(String id) {
    setState(() {
      if (!_revealedIds.remove(id)) _revealedIds.add(id);
    });
  }

  void _toggleReminder(DocumentRecord doc, bool enabled) {
    final idx = _documents.indexWhere((d) => d.id == doc.id);
    if (idx == -1) return;
    setState(() => _documents[idx] = doc.copyWith(reminderEnabled: enabled));
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();

    return Scaffold(
      backgroundColor: AppTheme.surfaceLight,
      appBar: AppBar(
        title: const Text(
          'Document Manager',
          style: TextStyle(fontWeight: FontWeight.w800, color: AppTheme.navy),
        ),
        backgroundColor: AppTheme.white,
        elevation: 0,
      ),
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(
              height: 52,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                itemCount: DocumentRecord.categories.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final cat = DocumentRecord.categories[index];
                  final selected = cat == _selectedCategory;
                  return ChoiceChip(
                    label: Text(cat),
                    selected: selected,
                    selectedColor: AppTheme.teal,
                    labelStyle: TextStyle(
                      color: selected ? AppTheme.white : AppTheme.navy,
                      fontWeight: FontWeight.w600,
                    ),
                    onSelected: (_) => setState(() => _selectedCategory = cat),
                  );
                },
              ),
            ),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.all(20),
                itemCount: _filtered.length,
                separatorBuilder: (_, _) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final doc = _filtered[index];
                  final revealed = _revealedIds.contains(doc.id);
                  final expired = doc.isExpiredAt(now);
                  final soon = doc.isExpiringSoonAt(now);

                  return Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppTheme.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: const Color(0xFFE2E8F0)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(
                              Icons.lock_outline,
                              color: AppTheme.teal,
                              size: 20,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                doc.title,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 15,
                                  color: AppTheme.navy,
                                ),
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: expired
                                    ? const Color(0xFFFEE2E2)
                                    : soon
                                        ? const Color(0xFFFEF3C7)
                                        : const Color(0xFFCCFBF1),
                                borderRadius: BorderRadius.circular(99),
                              ),
                              child: Text(
                                expired
                                    ? 'Expired'
                                    : soon
                                        ? 'Expiring Soon'
                                        : 'Protected',
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  color: expired
                                      ? const Color(0xFF991B1B)
                                      : soon
                                          ? const Color(0xFF92400E)
                                          : const Color(0xFF115E59),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                revealed
                                    ? doc.referenceNumber
                                    : doc.maskedReference,
                                key: Key('doc_ref_${doc.id}'),
                                style: const TextStyle(
                                  fontFamily: 'monospace',
                                  fontSize: 13,
                                  color: Color(0xFF334155),
                                ),
                              ),
                            ),
                            TextButton(
                              key: Key('reveal_${doc.id}'),
                              onPressed: () => _toggleReveal(doc.id),
                              style: TextButton.styleFrom(
                                foregroundColor: AppTheme.teal,
                              ),
                              child: Text(revealed ? 'Hide' : 'Show'),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                doc.expiryDate == null
                                    ? '${doc.category} · No expiry'
                                    : '${doc.category} · Expires ${doc.expiryDate!.year}-${doc.expiryDate!.month.toString().padLeft(2, '0')}-${doc.expiryDate!.day.toString().padLeft(2, '0')}',
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Color(0xFF64748B),
                                ),
                              ),
                            ),
                            Switch(
                              key: Key('reminder_${doc.id}'),
                              value: doc.reminderEnabled,
                              activeThumbColor: AppTheme.teal,
                              onChanged: (v) => _toggleReminder(doc, v),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
