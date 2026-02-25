class Expense {
  final int id;
  final double amount;
  final String category;
  final bool isRecurring;
  final String date;

  Expense({
    required this.id,
    required this.amount,
    required this.category,
    required this.isRecurring,
    required this.date,
  });

  factory Expense.fromJson(Map<String, dynamic> json) {
    return Expense(
      id: json['id'],
      amount: double.parse(json['amount'].toString()),
      category: json['category'],
      isRecurring: json['is_recurring'] == 1,
      date: json['date'],
    );
  }
}
