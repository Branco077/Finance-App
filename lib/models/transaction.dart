class TransactionModel {
  final String id;
  final String title;
  final String? description;
  final double amount;
  final bool isExpense;
  final DateTime createdAt;
  final String categoryId;

  TransactionModel({
    required this.id,
    required this.title,
    required this.description,
    required this.amount,
    required this.isExpense,
    required this.createdAt,
    required this.categoryId,
  });
}



