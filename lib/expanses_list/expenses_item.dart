import 'package:expense_app/models/expense.dart';
import 'package:flutter/material.dart';

class ExpensesItem extends StatelessWidget {
  const ExpensesItem({super.key, required this.expenses});
  final Expense expenses;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(padding: EdgeInsetsGeometry.all(20),child: Row(
        children: [
          Text(expenses.itemName),
          Spacer(),
          Text('${expenses.amount.toString()} Da')
          
        ],
      ),),
      
      );
  }
}
