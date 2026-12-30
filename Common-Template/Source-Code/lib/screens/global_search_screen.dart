import 'package:material_ui/material_ui.dart';

import '../models/checklist_item.dart';
import '../models/disaster_guide.dart';
import '../models/emergency_contact.dart';
import '../models/first_aid_guide.dart';
import '../theme/app_theme.dart';
import 'checklist_screen.dart';
import 'emergency_contacts_screen.dart';
import 'first_aid_screen.dart';
import 'guide_screen.dart';

enum SearchResultType {
  kitItem('Kit Item', Icons.inventory_2_outlined),
  disasterGuide('Disaster Guide', Icons.shield_outlined),
  firstAid('First Aid', Icons.medical_services_outlined),
  contact('Contact', Icons.phone_in_talk_outlined);

  const SearchResultType(this.label, this.icon);
  final String label;
  final IconData icon;
}

class SearchEntry {
  const SearchEntry({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.type,
    required this.onOpen,
  });

  final String id;
  final String title;
  final String subtitle;
  final SearchResultType type;
  final VoidCallback onOpen;
}

class GlobalSearchScreen extends StatefulWidget {
  const GlobalSearchScreen({
    super.key,
    this.initialQuery = '',
  });

  final String initialQuery;

  @override
  State<GlobalSearchScreen> createState() => _GlobalSearchScreenState();
}

class _GlobalSearchScreenState extends State<GlobalSearchScreen> {
  late final TextEditingController _queryController;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _query = widget.initialQuery;
    _queryController = TextEditingController(text: widget.initialQuery);
  }

  @override
  void dispose() {
    _queryController.dispose();
    super.dispose();
  }

  List<SearchEntry> _buildEntries(BuildContext context) {
    return [
      ...ChecklistItem.defaults.map(
        (item) => SearchEntry(
          id: 'kit_${item.id}',
          title: item.name,
          subtitle: '${item.category} · ${item.quantity} ${item.unit}',
          type: SearchResultType.kitItem,
          onOpen: () => Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => const ChecklistScreen(),
            ),
          ),
        ),
      ),
      ...DisasterGuide.defaults.map(
        (guide) => SearchEntry(
          id: 'guide_${guide.id}',
          title: guide.title,
          subtitle: guide.summary,
          type: SearchResultType.disasterGuide,
          onOpen: () => Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => DisasterGuideDetailScreen(guide: guide),
            ),
          ),
        ),
      ),
      ...FirstAidGuide.defaults.map(
        (aid) => SearchEntry(
          id: 'aid_${aid.id}',
          title: aid.title,
          subtitle: aid.summary,
          type: SearchResultType.firstAid,
          onOpen: () => Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => FirstAidDetailScreen(guide: aid),
            ),
          ),
        ),
      ),
      ...EmergencyContact.officialDefaults.map(
        (contact) => SearchEntry(
          id: 'contact_${contact.id}',
          title: '${contact.name} (${contact.number})',
          subtitle: contact.role,
          type: SearchResultType.contact,
          onOpen: () => Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => const EmergencyContactsScreen(),
            ),
          ),
        ),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final normalized = _query.trim().toLowerCase();
    final allEntries = _buildEntries(context);
    final results = normalized.isEmpty
        ? allEntries
        : allEntries
            .where(
              (entry) =>
                  entry.title.toLowerCase().contains(normalized) ||
                  entry.subtitle.toLowerCase().contains(normalized) ||
                  entry.type.label.toLowerCase().contains(normalized),
            )
            .toList();

    return Scaffold(
      backgroundColor: AppTheme.surfaceLight,
      appBar: AppBar(
        title: const Text(
          'Global Search',
          style: TextStyle(fontWeight: FontWeight.w800, color: AppTheme.navy),
        ),
        backgroundColor: AppTheme.white,
        elevation: 0,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 10),
              child: TextField(
                key: const Key('global_search_input'),
                controller: _queryController,
                onChanged: (value) => setState(() => _query = value),
                decoration: InputDecoration(
                  hintText: 'Search items, guides, first aid, or contacts...',
                  prefixIcon: const Icon(Icons.search, color: AppTheme.teal),
                  suffixIcon: _query.isEmpty
                      ? null
                      : IconButton(
                          icon: const Icon(Icons.clear),
                          onPressed: () {
                            _queryController.clear();
                            setState(() => _query = '');
                          },
                        ),
                  filled: true,
                  fillColor: AppTheme.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(color: Color(0xFFCBD5E1)),
                  ),
                ),
              ),
            ),
            Expanded(
              child: results.isEmpty
                  ? const Center(
                      child: Text(
                        'No matching results found.',
                        style: TextStyle(color: Color(0xFF64748B)),
                      ),
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(20, 6, 20, 24),
                      itemCount: results.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 10),
                      itemBuilder: (context, index) {
                        final entry = results[index];
                        return Material(
                          color: AppTheme.white,
                          borderRadius: BorderRadius.circular(18),
                          child: InkWell(
                            key: Key('search_result_${entry.id}'),
                            borderRadius: BorderRadius.circular(18),
                            onTap: entry.onOpen,
                            child: Container(
                              padding: const EdgeInsets.all(14),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(18),
                                border: Border.all(
                                  color: const Color(0xFFE2E8F0),
                                ),
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFCCFBF1),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Icon(
                                      entry.type.icon,
                                      color: AppTheme.teal,
                                      size: 20,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          entry.title,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.w700,
                                            fontSize: 14,
                                            color: AppTheme.navy,
                                          ),
                                        ),
                                        Text(
                                          '${entry.type.label} · ${entry.subtitle}',
                                          style: const TextStyle(
                                            fontSize: 12,
                                            color: Color(0xFF64748B),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const Icon(
                                    Icons.chevron_right_rounded,
                                    color: Color(0xFF94A3B8),
                                  ),
                                ],
                              ),
                            ),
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
