import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/utils/formatters.dart';
import '../../models/expense.dart';
import '../../providers/expense_providers.dart';
import '../screens/add_edit_expense_screen.dart';
import 'category_style.dart';

Future<bool> confirmDeleteExpense(BuildContext context, Expense expense) async {
  final result = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: const Text('Delete expense?'),
      content: Text('"${expense.title}" will be permanently removed.'),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(ctx).pop(false),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () => Navigator.of(ctx).pop(true),
          child: const Text('Delete'),
        ),
      ],
    ),
  );
  return result ?? false;
}

class ExpenseTile extends ConsumerWidget {
  final Expense expense;
  const ExpenseTile({super.key, required this.expense});

  Future<void> _delete(BuildContext context, WidgetRef ref) async {
    final messenger = ScaffoldMessenger.of(context);
    try {
      await ref.read(expensesProvider.notifier).deleteExpense(expense.id);
      messenger.showSnackBar(const SnackBar(content: Text('Expense deleted')));
    } catch (_) {
      messenger.showSnackBar(
        const SnackBar(content: Text('Could not delete the expense')),
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Dismissible(
      key: ValueKey(expense.id),
      direction: DismissDirection.endToStart,
      background: Container(
        color: Colors.red,
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 24),
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      confirmDismiss: (_) => confirmDeleteExpense(context, expense),
      onDismissed: (_) => _delete(context, ref),
      child: Card(
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        child: ListTile(
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => AddEditExpenseScreen(expense: expense),
            ),
          ),
          leading: CircleAvatar(child: Icon(expense.category.icon)),
          title: Text(expense.title),
          subtitle: Text(
            '${expense.category.label} • ${formatDate(expense.date)}',
          ),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                formatMoney(expense.amount),
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              IconButton(
                tooltip: 'Delete',
                icon: const Icon(Icons.delete_outline),
                onPressed: () async {
                  if (await confirmDeleteExpense(context, expense)) {
                    if (context.mounted) await _delete(context, ref);
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}