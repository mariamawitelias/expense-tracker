enum ExpenseCategory {
  food('Food'),
  transport('Transport'),
  shopping('Shopping'),
  bills('Bills'),
  entertainment('Entertainment'),
  other('Other');

  final String label;
  const ExpenseCategory(this.label);
}