import 'package:expense_app/expanses_list/expenses_item.dart';
import 'package:expense_app/models/expense.dart';
import 'package:flutter/material.dart';
class Expanses_list extends StatelessWidget {
  const Expanses_list({
    super.key,
    required this.expenses,
  });

  final List<Expense> expenses;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(itemCount:expenses.length,itemBuilder: ( context,index) => Dismissible(
      key: ValueKey(expenses[index]),
     child:  ExpensesItem(expenses: expenses[index])));

  }
}