import 'package:uuid/uuid.dart';

enum Category { needs, wants, savings }

class Expense {
  final String id;
  final String itemName;
  final double amount;
  final DateTime date;
  final Category category;

  Expense({
    required this.itemName,
    required this.amount,
    required this.date,
    required this.category,
  }) : id = Uuid().v4();
}
