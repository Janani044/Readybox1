import 'package:material_ui/material_ui.dart';

import '../models/family_plan.dart';
import '../services/family_plan_service.dart';
import '../theme/app_theme.dart';

class FamilyPreparednessScreen extends StatefulWidget {
  const FamilyPreparednessScreen({
    super.key,
    this.initialPlan = FamilyPlan.defaults,
    this.userId,
    this.service,
  });

  final FamilyPlan initialPlan;
  final String? userId;
  final FamilyPlanService? service;

  @override
  State<FamilyPreparednessScreen> createState() =>
      _FamilyPreparednessScreenState();
}

class _FamilyPreparednessScreenState extends State<FamilyPreparednessScreen> {
  late List<FamilyMember> _members;
  late List<MeetingPoint> _meetingPoints;
  late TextEditingController _commController;
  late TextEditingController _outOfAreaController;

  @override
  void initState() {
    super.initState();
    _members = List<FamilyMember>.from(widget.initialPlan.members);
    _meetingPoints = List<MeetingPoint>.from(widget.initialPlan.meetingPoints);
    _commController =
        TextEditingController(text: widget.initialPlan.communicationPlan);
    _outOfAreaController =
        TextEditingController(text: widget.initialPlan.outOfAreaContact);
  }

  @override
  void dispose() {
    _commController.dispose();
    _outOfAreaController.dispose();
    super.dispose();
  }

  Future<void> _savePlan() async {
    final userId = widget.userId;
    final service = widget.service;
    if (userId != null && service != null) {
      await service.savePlan(
        userId,
        FamilyPlan(
          members: _members,
          meetingPoints: _meetingPoints,
          communicationPlan: _commController.text.trim(),
          outOfAreaContact: _outOfAreaController.text.trim(),
        ),
      );
    }
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Family preparedness plan saved')),
    );
  }

  Future<void> _addMember() async {
    final member = await showDialog<FamilyMember>(
      context: context,
      builder: (_) => const _AddMemberDialog(),
    );
    if (member == null || !mounted) return;
    setState(() => _members.add(member));
    _savePlan();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.surfaceLight,
      appBar: AppBar(
        title: const Text(
          'Family Preparedness',
          style: TextStyle(fontWeight: FontWeight.w800, color: AppTheme.navy),
        ),
        backgroundColor: AppTheme.white,
        elevation: 0,
        actions: [
          IconButton(
            key: const Key('save_family_plan_button'),
            tooltip: 'Save plan',
            icon: const Icon(Icons.save_outlined, color: AppTheme.teal),
            onPressed: _savePlan,
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Row(
              children: [
                const Expanded(
                  child: Text(
                    'Family Members',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w800,
                      color: AppTheme.navy,
                    ),
                  ),
                ),
                TextButton.icon(
                  key: const Key('add_family_member_button'),
                  onPressed: _addMember,
                  icon: const Icon(Icons.add, size: 18),
                  label: const Text('Add'),
                  style: TextButton.styleFrom(foregroundColor: AppTheme.teal),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ..._members.map(
              (m) => Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppTheme.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                ),
                child: Row(
                  children: [
                    const CircleAvatar(
                      backgroundColor: Color(0xFFCCFBF1),
                      child: Icon(Icons.person_outline, color: AppTheme.teal),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            m.name,
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              color: AppTheme.navy,
                            ),
                          ),
                          Text(
                            '${m.relation} · ${m.phone}',
                            style: const TextStyle(
                              fontSize: 12,
                              color: Color(0xFF475569),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 18),
            const Text(
              'Meeting Points',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w800,
                color: AppTheme.navy,
              ),
            ),
            const SizedBox(height: 10),
            ..._meetingPoints.map(
              (p) => Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppTheme.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.location_on_outlined,
                      color: AppTheme.navy,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            p.label,
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              color: AppTheme.navy,
                            ),
                          ),
                          Text(
                            p.address,
                            style: const TextStyle(
                              fontSize: 12,
                              color: Color(0xFF475569),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 18),
            const Text(
              'Communication Plan',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w800,
                color: AppTheme.navy,
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              key: const Key('communication_plan_input'),
              controller: _commController,
              maxLines: 3,
              decoration: InputDecoration(
                filled: true,
                fillColor: AppTheme.white,
                hintText: 'How will your family check in during an emergency?',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              key: const Key('out_of_area_contact_input'),
              controller: _outOfAreaController,
              decoration: InputDecoration(
                filled: true,
                fillColor: AppTheme.white,
                labelText: 'Out-of-Area Emergency Contact',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AddMemberDialog extends StatefulWidget {
  const _AddMemberDialog();

  @override
  State<_AddMemberDialog> createState() => _AddMemberDialogState();
}

class _AddMemberDialogState extends State<_AddMemberDialog> {
  final _nameController = TextEditingController();
  final _relationController = TextEditingController(text: 'Family');
  final _phoneController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _relationController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Add Family Member'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            key: const Key('member_name_input'),
            controller: _nameController,
            decoration: const InputDecoration(labelText: 'Full name'),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _relationController,
            decoration: const InputDecoration(labelText: 'Relationship'),
          ),
          const SizedBox(height: 10),
          TextField(
            key: const Key('member_phone_input'),
            controller: _phoneController,
            keyboardType: TextInputType.phone,
            decoration: const InputDecoration(labelText: 'Phone number'),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          key: const Key('save_member_button'),
          onPressed: () {
            final name = _nameController.text.trim();
            final phone = _phoneController.text.trim();
            if (name.isEmpty || phone.isEmpty) return;
            Navigator.of(context).pop(
              FamilyMember(
                id: 'member_${DateTime.now().microsecondsSinceEpoch}',
                name: name,
                relation: _relationController.text.trim().isEmpty
                    ? 'Family'
                    : _relationController.text.trim(),
                phone: phone,
              ),
            );
          },
          child: const Text('Add'),
        ),
      ],
    );
  }
}
