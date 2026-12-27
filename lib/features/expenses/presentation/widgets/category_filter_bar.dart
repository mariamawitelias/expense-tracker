import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/expense_category.dart';
import '../../providers/expense_providers.dart';
import 'category_style.dart';

class CategoryFilterBar extends ConsumerWidget {
  const CategoryFilterBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(selectedCategoryProvider); // rebuilds on change
    final notifier = ref.read(selectedCategoryProvider.notifier);

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: [
          FilterChip(
            label: const Text('All'),
            selected: selected == null,
            onSelected: (_) => notifier.select(null),
          ),
          for (final category in ExpenseCategory.values) ...[
            const SizedBox(width: 8),
            FilterChip(
              avatar: Icon(category.icon, size: 18),
              label: Text(category.label),
              selected: selected == category,
              // Tapping the selected chip again clears the filter.
              onSelected: (_) =>
                  notifier.select(selected == category ? null : category),
            ),
          ],
        ],
      ),
    );
  }
}