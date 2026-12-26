import '../models/expense.dart';
import '../models/expense_category.dart';

class ExpenseRepository {
  final List<Expense> _expenses = [
    Expense(
      id: '1',
      title: 'Lunch at cafe',
      amount: 180,
      category: ExpenseCategory.food,
      date: DateTime.now().subtract(const Duration(days: 1)),
    ),
    Expense(
      id: '2',
      title: 'Bus fare',
      amount: 25,
      category: ExpenseCategory.transport,
      date: DateTime.now().subtract(const Duration(days: 2)),
    ),
    Expense(
      id: '3',
      title: 'Internet bill',
      amount: 900,
      category: ExpenseCategory.bills,
      date: DateTime.now().subtract(const Duration(days: 5)),
    ),
  ];

  int _nextId = 4;

  /// Debug switch used to demonstrate the error + retry UI.
  bool simulateError = false;

  Future<List<Expense>> fetchAll() async {
    await Future.delayed(const Duration(milliseconds: 800));
    if (simulateError) {
      throw Exception('Could not load expenses. Please try again.');
    }
    return List.unmodifiable(_expenses);
  }

  Future<Expense> add({
    required String title,
    required double amount,
    required ExpenseCategory category,
    required DateTime date,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));
    final expense = Expense(
      id: (_nextId++).toString(),
      title: title,
      amount: amount,
      category: category,
      date: date,
    );
    _expenses.add(expense);
    return expense;
  }

  Future<Expense> update(Expense expense) async {
    await Future.delayed(const Duration(milliseconds: 500));
    final index = _expenses.indexWhere((e) => e.id == expense.id);
    if (index == -1) throw Exception('Expense not found');
    _expenses[index] = expense;
    return expense;
  }

  Future<void> delete(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    _expenses.removeWhere((e) => e.id == id);
  }
}