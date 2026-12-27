import 'package:flutter/material.dart';
import '../../models/expense_category.dart';

extension ExpenseCategoryStyle on ExpenseCategory {
  IconData get icon => switch (this) {
        ExpenseCategory.food => Icons.restaurant,
        ExpenseCategory.transport => Icons.directions_bus,
        ExpenseCategory.shopping => Icons.shopping_bag,
        ExpenseCategory.bills => Icons.receipt_long,
        ExpenseCategory.entertainment => Icons.movie,
        ExpenseCategory.other => Icons.category,
      };
}