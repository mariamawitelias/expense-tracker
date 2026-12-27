import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/expense_providers.dart';
import '../widgets/category_filter_bar.dart';
import '../widgets/error_view.dart';
import '../widgets/expense_tile.dart';
import '../widgets/summary_card.dart';
import 'add_edit_expense_screen.dart';

class ExpenseListScreen extends ConsumerWidget {
  const ExpenseListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final expensesAsync = ref.watch(filteredExpensesProvider);
    final selected = ref.watch(selectedCategoryProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Expense Tracker'),
        actions: [
          PopupMenuButton<String>(
            onSelected: (value) {
              final repo = ref.read(expenseRepositoryProvider);
              if (value == 'error') {
                repo.simulateError = true;
                ref.invalidate(expensesProvider); // forces a reload → fails
              } else {
                repo.simulateError = false; // then tap Retry
              }
            },
            itemBuilder: (_) => const [
              PopupMenuItem(value: 'error', child: Text('Simulate load error')),
              PopupMenuItem(value: 'fix', child: Text('Stop simulating error')),
            ],
          ),
        ],
      ),
      body: expensesAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => ErrorView(
          message: error.toString().replaceFirst('Exception: ', ''),
          // invalidate = throw away the state and run build() again
          onRetry: () => ref.invalidate(expensesProvider),
        ),
        data: (expenses) => Column(
          children: [
            const SummaryCard(),
            const CategoryFilterBar(),
            const SizedBox(height: 8),
            Expanded(
              child: expenses.isEmpty
                  ? Center(
                      child: Text(
                        selected == null
                            ? 'No expenses yet.\nTap + to add one!'
                            : 'No ${selected.label} expenses.',
                        textAlign: TextAlign.center,
                      ),
                    )
                  : ListView.builder(
                      itemCount: expenses.length,
                      itemBuilder: (context, index) =>
                          ExpenseTile(expense: expenses[index]),
                    ),
            ),
          ],
        ),
      ),
      floatingActionButton: expensesAsync.hasValue
          ? FloatingActionButton.extended(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const AddEditExpenseScreen()),
              ),
              icon: const Icon(Icons.add),
              label: const Text('Add Expense'),
            )
          : null,
    );
  }
}
