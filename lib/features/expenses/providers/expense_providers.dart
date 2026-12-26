import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/expense_repository.dart';
import '../models/expense.dart';
import '../models/expense_category.dart';

final expenseRepositoryProvider = Provider<ExpenseRepository>((ref) {
  return ExpenseRepository();
});
class ExpensesNotifier extends AsyncNotifier<List<Expense>> {
  @override
  Future<List<Expense>> build() {
   return ref.read(expenseRepositoryProvider).fetchAll();
  }

  Future<void> addExpense({
    required String title,
    required double amount,
    required ExpenseCategory category,
    required DateTime date,
  }) async {
    final repo = ref.read(expenseRepositoryProvider);
    final created = await repo.add(
      title: title,
      amount: amount,
      category: category,
      date: date,
    );
    final current = state.value ?? const <Expense>[];
    state = AsyncData([...current, created]);
  }

  Future<void> updateExpense(Expense expense) async {
    final updated = await ref.read(expenseRepositoryProvider).update(expense);
    final current = state.value ?? const <Expense>[];
    // New list: swap the matching item, keep everything else.
    state = AsyncData([
      for (final e in current) e.id == updated.id ? updated : e,
    ]);
  }

 Future<void> deleteExpense(String id) async {
    final previous = state.value ?? const <Expense>[];
    state = AsyncData(previous.where((e) => e.id != id).toList());
    try {
      await ref.read(expenseRepositoryProvider).delete(id);
    } catch (_) {
      state = AsyncData(previous); // roll back
      rethrow;
    }
  }
}

final expensesProvider =
    AsyncNotifierProvider<ExpensesNotifier, List<Expense>>(
  ExpensesNotifier.new,
);

class SelectedCategoryNotifier extends Notifier<ExpenseCategory?> {
  @override
  ExpenseCategory? build() => null;

  void select(ExpenseCategory? category) => state = category;
}

final selectedCategoryProvider =
    NotifierProvider<SelectedCategoryNotifier, ExpenseCategory?>(
  SelectedCategoryNotifier.new,
);

final filteredExpensesProvider = Provider<AsyncValue<List<Expense>>>((ref) {
  final expenses = ref.watch(expensesProvider);
  final category = ref.watch(selectedCategoryProvider);

   return expenses.whenData((list) {
    final filtered = category == null
        ? list
        : list.where((e) => e.category == category).toList();
    return [...filtered]..sort((a, b) => b.date.compareTo(a.date));
  });
});

final totalSpentProvider = Provider<double>((ref) {
  final list = ref.watch(expensesProvider).value ?? const <Expense>[];
  return list.fold(0.0, (sum, e) => sum + e.amount);
});

final filteredTotalProvider = Provider<double>((ref) {
  final list = ref.watch(filteredExpensesProvider).value ?? const <Expense>[];
  return list.fold(0.0, (sum, e) => sum + e.amount);
});

final categoryTotalsProvider = Provider<Map<ExpenseCategory, double>>((ref) {
  final list = ref.watch(expensesProvider).value ?? const <Expense>[];
  final totals = <ExpenseCategory, double>{};
  for (final e in list) {
    totals.update(e.category, (v) => v + e.amount, ifAbsent: () => e.amount);
  }
  return totals;
});