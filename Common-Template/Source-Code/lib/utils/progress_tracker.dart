import '../models/checklist_item.dart';

class CategoryProgress {
  const CategoryProgress({
    required this.category,
    required this.completed,
    required this.total,
  });

  final String category;
  final int completed;
  final int total;

  int get pending => total - completed;
  double get ratio => total == 0 ? 0 : completed / total;
  int get percentage => (ratio * 100).round();
}

class ProgressSummary {
  const ProgressSummary({
    required this.completedItems,
    required this.pendingItems,
    required this.totalItems,
    required this.byCategory,
  });

  final int completedItems;
  final int pendingItems;
  final int totalItems;
  final List<CategoryProgress> byCategory;

  double get ratio => totalItems == 0 ? 0 : completedItems / totalItems;
  int get percentage => (ratio * 100).round();
}

abstract final class ProgressTracker {
  static ProgressSummary calculate(List<ChecklistItem> items) {
    final completed = items.where((i) => i.isPacked).length;
    final total = items.length;
    final pending = total - completed;

    final grouped = <String, List<ChecklistItem>>{};
    for (final item in items) {
      grouped.putIfAbsent(item.category, () => []).add(item);
    }

    final byCategory = grouped.entries
        .map(
          (entry) => CategoryProgress(
            category: entry.key,
            completed: entry.value.where((i) => i.isPacked).length,
            total: entry.value.length,
          ),
        )
        .toList()
      ..sort((a, b) => a.category.compareTo(b.category));

    return ProgressSummary(
      completedItems: completed,
      pendingItems: pending,
      totalItems: total,
      byCategory: byCategory,
    );
  }
}
