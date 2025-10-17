class Expense {
  String description;
  double amount;
  String category;
  DateTime date;

  Expense({
    required this.description,
    required this.amount,
    required this.category,
    required this.date,
  });

  @override
  String toString() {
    return '$description - \\\$${amount.toStringAsFixed(2)}';
  }
}

void main() {
  List<Expense> expenses = [
    Expense(
      description: 'Coffee',
      amount: 4.50,
      category: 'Food',
      date: DateTime.now(),
    ),
    Expense(
      description: 'Groceries',
      amount: 85.50,
      category: 'Food',
      date: DateTime.now(),
    ),
    Expense(
      description: 'Netflix',
      amount: 15.99,
      category: 'Entertainment',
      date: DateTime.now(),
    ),
  ];

  for (var expense in expenses) {
    print(expense);
  }
}
