import 'package:material_ui/material_ui.dart';

import '../models/emergency_contact.dart';
import '../theme/app_theme.dart';

class EmergencyContactsScreen extends StatefulWidget {
  const EmergencyContactsScreen({
    super.key,
    this.officialContacts = EmergencyContact.officialDefaults,
    this.initialPersonalContacts = const [],
    this.onCall,
  });

  final List<EmergencyContact> officialContacts;
  final List<EmergencyContact> initialPersonalContacts;
  final ValueChanged<EmergencyContact>? onCall;

  @override
  State<EmergencyContactsScreen> createState() =>
      _EmergencyContactsScreenState();
}

class _EmergencyContactsScreenState extends State<EmergencyContactsScreen> {
  late List<EmergencyContact> _personalContacts;

  @override
  void initState() {
    super.initState();
    _personalContacts = List<EmergencyContact>.from(
      widget.initialPersonalContacts,
    );
  }

  void _callContact(EmergencyContact contact) {
    if (widget.onCall != null) {
      widget.onCall!(contact);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Dialing ${contact.name} (${contact.number})...')),
      );
    }
  }

  Future<void> _addPersonalContact() async {
    final added = await showDialog<EmergencyContact>(
      context: context,
      builder: (_) => const _PersonalContactDialog(),
    );
    if (added == null || !mounted) return;
    setState(() => _personalContacts.add(added));
  }

  void _deletePersonalContact(int index) {
    setState(() => _personalContacts.removeAt(index));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.surfaceLight,
      floatingActionButton: FloatingActionButton.extended(
        key: const Key('add_contact_fab'),
        onPressed: _addPersonalContact,
        backgroundColor: AppTheme.teal,
        foregroundColor: AppTheme.white,
        icon: const Icon(Icons.person_add_alt_1_outlined),
        label: const Text('Add Contact'),
      ),
      appBar: AppBar(
        title: const Text(
          'Emergency Contacts',
          style: TextStyle(
            fontWeight: FontWeight.w800,
            color: AppTheme.navy,
          ),
        ),
        backgroundColor: AppTheme.white,
        elevation: 0,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 90),
          children: [
            const Text(
              'Official Helplines',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w800,
                color: AppTheme.navy,
              ),
            ),
            const SizedBox(height: 12),
            ...widget.officialContacts.map(
              (c) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: _ContactCard(
                  contact: c,
                  onCall: () => _callContact(c),
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Personal Contacts',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w800,
                color: AppTheme.navy,
              ),
            ),
            const SizedBox(height: 12),
            if (_personalContacts.isEmpty)
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppTheme.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                ),
                child: const Text(
                  'No personal contacts added yet. Tap "Add Contact" to save family or neighbor numbers.',
                  style: TextStyle(color: Color(0xFF64748B), fontSize: 13),
                ),
              )
            else
              ...List.generate(_personalContacts.length, (index) {
                final c = _personalContacts[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: _ContactCard(
                    contact: c,
                    onCall: () => _callContact(c),
                    onDelete: () => _deletePersonalContact(index),
                  ),
                );
              }),
          ],
        ),
      ),
    );
  }
}

class _ContactCard extends StatelessWidget {
  const _ContactCard({
    required this.contact,
    required this.onCall,
    this.onDelete,
  });

  final EmergencyContact contact;
  final VoidCallback onCall;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: contact.accentColor.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(contact.icon, color: contact.accentColor, size: 24),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  contact.name,
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 15,
                    color: AppTheme.navy,
                  ),
                ),
                Text(
                  '${contact.number} · ${contact.role}',
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF475569),
                  ),
                ),
              ],
            ),
          ),
          if (onDelete != null)
            IconButton(
              key: Key('delete_contact_${contact.id}'),
              icon: const Icon(Icons.delete_outline, color: Color(0xFFDC2626)),
              onPressed: onDelete,
            ),
          FilledButton.icon(
            key: Key('call_contact_${contact.id}'),
            onPressed: onCall,
            style: FilledButton.styleFrom(
              backgroundColor: contact.accentColor,
              foregroundColor: AppTheme.white,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            ),
            icon: const Icon(Icons.call, size: 16),
            label: const Text('Call'),
          ),
        ],
      ),
    );
  }
}

class _PersonalContactDialog extends StatefulWidget {
  const _PersonalContactDialog();

  @override
  State<_PersonalContactDialog> createState() => _PersonalContactDialogState();
}

class _PersonalContactDialogState extends State<_PersonalContactDialog> {
  final _nameController = TextEditingController();
  final _numberController = TextEditingController();
  final _roleController = TextEditingController(text: 'Family');

  @override
  void dispose() {
    _nameController.dispose();
    _numberController.dispose();
    _roleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Add Personal Contact'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            key: const Key('contact_name_input'),
            controller: _nameController,
            decoration: const InputDecoration(labelText: 'Name'),
          ),
          const SizedBox(height: 10),
          TextField(
            key: const Key('contact_number_input'),
            controller: _numberController,
            keyboardType: TextInputType.phone,
            decoration: const InputDecoration(labelText: 'Phone number'),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _roleController,
            decoration: const InputDecoration(labelText: 'Relationship / Role'),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          key: const Key('save_contact_button'),
          onPressed: () {
            final name = _nameController.text.trim();
            final number = _numberController.text.trim();
            if (name.isEmpty || number.isEmpty) return;
            Navigator.of(context).pop(
              EmergencyContact(
                id: 'personal_${DateTime.now().microsecondsSinceEpoch}',
                name: name,
                number: number,
                role: _roleController.text.trim().isEmpty
                    ? 'Personal'
                    : _roleController.text.trim(),
              ),
            );
          },
          child: const Text('Save'),
        ),
      ],
    );
  }
}
