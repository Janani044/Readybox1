import 'package:material_ui/material_ui.dart';

import '../models/checklist_item.dart';
import '../services/checklist_service.dart';
import '../theme/app_theme.dart';

class ChecklistScreen extends StatefulWidget {
  const ChecklistScreen({
    super.key,
    this.initialItems = ChecklistItem.defaults,
    this.userId,
    this.checklistService,
  });

  final List<ChecklistItem> initialItems;
  final String? userId;
  final ChecklistService? checklistService;

  @override
  State<ChecklistScreen> createState() => _ChecklistScreenState();
}

class _ChecklistScreenState extends State<ChecklistScreen> {
  late List<ChecklistItem> _items;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _items = List<ChecklistItem>.from(widget.initialItems);
  }

  int get _packedCount => _items.where((i) => i.isPacked).length;

  double get _progress =>
      _items.isEmpty ? 0 : _packedCount / _items.length;

  Future<void> _persistItem(ChecklistItem item) async {
    final userId = widget.userId;
    final service = widget.checklistService;
    if (userId == null || service == null) return;
    setState(() => _saving = true);
    await service.saveItem(userId, item);
    if (mounted) setState(() => _saving = false);
  }

  void _togglePacked(int index, bool value) {
    final updated = _items[index].copyWith(isPacked: value);
    setState(() => _items[index] = updated);
    _persistItem(updated);
  }

  void _updateQuantity(int index, int delta) {
    final nextQty = (_items[index].quantity + delta).clamp(1, 99);
    if (nextQty == _items[index].quantity) return;
    final updated = _items[index].copyWith(quantity: nextQty);
    setState(() => _items[index] = updated);
    _persistItem(updated);
  }

  Future<void> _openItemDialog({int? editIndex}) async {
    final existing = editIndex != null ? _items[editIndex] : null;
    final result = await showDialog<ChecklistItem>(
      context: context,
      builder: (_) => _ItemDialog(existing: existing),
    );
    if (result == null || !mounted) return;

    setState(() {
      if (editIndex != null) {
        _items[editIndex] = result;
      } else {
        _items.add(result);
      }
    });
    _persistItem(result);
  }

  Future<void> _confirmDelete(int index) async {
    final item = _items[index];
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete item?'),
        content: Text('Remove "${item.name}" from your emergency checklist?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            key: const Key('confirm_delete_button'),
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFFDC2626),
            ),
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;
    setState(() => _items.removeAt(index));
    final userId = widget.userId;
    final service = widget.checklistService;
    if (userId != null && service != null) {
      await service.deleteItem(userId, item.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    final percent = '${(_progress * 100).round()}%';

    return Scaffold(
      backgroundColor: AppTheme.surfaceLight,
      floatingActionButton: FloatingActionButton.extended(
        key: const Key('add_item_fab'),
        onPressed: () => _openItemDialog(),
        backgroundColor: AppTheme.teal,
        foregroundColor: AppTheme.white,
        icon: const Icon(Icons.add),
        label: const Text('Add Item'),
      ),
      appBar: AppBar(
        title: const Text(
          'Emergency Checklist',
          style: TextStyle(
            fontWeight: FontWeight.w800,
            color: AppTheme.navy,
          ),
        ),
        backgroundColor: AppTheme.white,
        elevation: 0,
        actions: [
          if (_saving)
            const Padding(
              padding: EdgeInsets.only(right: 16),
              child: Center(
                child: SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: AppTheme.teal,
                  ),
                ),
              ),
            ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              margin: const EdgeInsets.fromLTRB(20, 16, 20, 8),
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: AppTheme.navy,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Expanded(
                        child: Text(
                          'Packing Status',
                          style: TextStyle(
                            color: AppTheme.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      Text(
                        '$percent packed',
                        key: const Key('checklist_progress_label'),
                        style: const TextStyle(
                          color: AppTheme.tealLight,
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(99),
                    child: LinearProgressIndicator(
                      value: _progress,
                      minHeight: 8,
                      backgroundColor: const Color(0x33FFFFFF),
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        AppTheme.tealLight,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '$_packedCount of ${_items.length} essential items packed',
                    style: const TextStyle(
                      color: Color(0xD9FFFFFF),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                itemCount: _items.length,
                separatorBuilder: (_, _) => const SizedBox(height: 10),
                itemBuilder: (context, index) {
                  final item = _items[index];
                  return Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: AppTheme.white,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: item.isPacked
                            ? AppTheme.teal
                            : const Color(0xFFE2E8F0),
                      ),
                    ),
                    child: Row(
                      children: [
                        Checkbox(
                          key: Key('checkbox_${item.id}'),
                          value: item.isPacked,
                          activeColor: AppTheme.teal,
                          onChanged: (value) =>
                              _togglePacked(index, value ?? false),
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.name,
                                style: TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 14,
                                  color: AppTheme.navy,
                                  decoration: item.isPacked
                                      ? TextDecoration.lineThrough
                                      : null,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                '${item.category} · ${item.isPacked ? 'Packed' : 'Pending'}',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: item.isPacked
                                      ? AppTheme.teal
                                      : const Color(0xFF64748B),
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          key: Key('dec_${item.id}'),
                          icon: const Icon(Icons.remove_circle_outline),
                          color: AppTheme.navy,
                          onPressed: () => _updateQuantity(index, -1),
                        ),
                        Text(
                          '${item.quantity}',
                          key: Key('qty_${item.id}'),
                          style: const TextStyle(
                            fontWeight: FontWeight.w800,
                            color: AppTheme.navy,
                          ),
                        ),
                        IconButton(
                          key: Key('inc_${item.id}'),
                          icon: const Icon(Icons.add_circle_outline),
                          color: AppTheme.teal,
                          onPressed: () => _updateQuantity(index, 1),
                        ),
                        IconButton(
                          key: Key('edit_${item.id}'),
                          tooltip: 'Edit item',
                          icon: const Icon(Icons.edit_outlined, size: 20),
                          color: AppTheme.navy,
                          onPressed: () => _openItemDialog(editIndex: index),
                        ),
                        IconButton(
                          key: Key('delete_${item.id}'),
                          tooltip: 'Delete item',
                          icon: const Icon(Icons.delete_outline, size: 20),
                          color: const Color(0xFFDC2626),
                          onPressed: () => _confirmDelete(index),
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

class _ItemDialog extends StatefulWidget {
  const _ItemDialog({this.existing});

  final ChecklistItem? existing;

  @override
  State<_ItemDialog> createState() => _ItemDialogState();
}

class _ItemDialogState extends State<_ItemDialog> {
  static const List<String> _categories = [
    'Food',
    'Water',
    'First Aid',
    'Documents',
    'Communication',
    'Clothing',
    'Hygiene',
  ];

  late final TextEditingController _nameController;
  late final TextEditingController _qtyController;
  late String _category;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.existing?.name ?? '');
    _qtyController = TextEditingController(
      text: (widget.existing?.quantity ?? 1).toString(),
    );
    final initialCat = widget.existing?.category ?? 'Food';
    _category = _categories.contains(initialCat) ? initialCat : _categories.first;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _qtyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final existing = widget.existing;
    return AlertDialog(
      title: Text(existing == null ? 'Add Kit Item' : 'Edit Kit Item'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            key: const Key('item_name_input'),
            controller: _nameController,
            decoration: const InputDecoration(labelText: 'Item name'),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            initialValue: _category,
            decoration: const InputDecoration(labelText: 'Category'),
            items: _categories
                .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                .toList(),
            onChanged: (value) {
              if (value != null) setState(() => _category = value);
            },
          ),
          const SizedBox(height: 12),
          TextField(
            key: const Key('item_qty_input'),
            controller: _qtyController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'Quantity'),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          key: const Key('save_item_button'),
          onPressed: () {
            final name = _nameController.text.trim();
            if (name.isEmpty) return;
            final qty =
                (int.tryParse(_qtyController.text.trim()) ?? 1).clamp(1, 99);
            final item = (existing ??
                    ChecklistItem(
                      id: 'item_${DateTime.now().microsecondsSinceEpoch}',
                      name: name,
                      category: _category,
                      quantity: qty,
                    ))
                .copyWith(name: name, category: _category, quantity: qty);
            Navigator.of(context).pop(item);
          },
          child: Text(existing == null ? 'Add' : 'Save'),
        ),
      ],
    );
  }
}
