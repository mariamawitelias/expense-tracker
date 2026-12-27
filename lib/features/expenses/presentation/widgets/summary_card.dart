import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/utils/formatters.dart';
import '../../providers/expense_providers.dart';
import 'category_style.dart';

class SummaryCard extends ConsumerWidget {
  const SummaryCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // The widget contains NO math. It only displays derived providers.
    final total = ref.watch(totalSpentProvider);
    final filteredTotal = ref.watch(filteredTotalProvider);
    final selected = ref.watch(selectedCategoryProvider);
    final breakdown = ref.watch(categoryTotalsProvider);
    final scheme = Theme.of(context).colorScheme;

    final entries = breakdown.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    return Card(
      color: scheme.primaryContainer,
      margin: const EdgeInsets.all(12),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Total spent'),
                    Text(
                      formatMoney(total),
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ],
                ),
                if (selected != null)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(selected.label),
                      Text(
                        formatMoney(filteredTotal),
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ],
                  ),
              ],
            ),
          ),
          ExpansionTile(
            shape: const Border(),
            collapsedShape: const Border(),
            title: const Text('Breakdown by category'),
            children: [
              if (entries.isEmpty)
                const Padding(
                  padding: EdgeInsets.all(16),
                  child: Text('No data yet'),
                ),
              for (final entry in entries)
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  child: Row(
                    children: [
                      Icon(entry.key.icon, size: 20),
                      const SizedBox(width: 8),
                      SizedBox(width: 100, child: Text(entry.key.label)),
                      Expanded(
                        child: LinearProgressIndicator(
                          value: total == 0 ? 0 : entry.value / total,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(formatMoney(entry.value)),
                    ],
                  ),
                ),
              const SizedBox(height: 8),
            ],
          ),
        ],
      ),
    );
  }
}