class Transaction {
  final String title;
  final double amount;
  final bool isExpense; // true = expense, false = income
  final String category;
  final DateTime date;

  Transaction({
    required this.title,
    required this.amount,
    required this.isExpense,
    required this.category,
    required this.date,
  });

    Map<String, dynamic> toMap() => {
        'title': title,
        'amount': amount,
        'isExpense': isExpense,
        'category': category,
        'date': date.toIso8601String(),
      };

  factory Transaction.fromMap(Map<String, dynamic> map) => Transaction(
        title: map['title'] as String,
        amount: (map['amount'] as num).toDouble(),
        isExpense: map['isExpense'] as bool,
        category: map['category'] as String,
        date: DateTime.parse(map['date'] as String),
      );
}