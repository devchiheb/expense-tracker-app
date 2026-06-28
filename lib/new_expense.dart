import 'package:expense_app/models/expense.dart';
import 'package:flutter/material.dart';

class NewExpense extends StatefulWidget {
  const NewExpense({required this.onaddexpense, super.key});
  final void Function(Expense value) onaddexpense;
  @override
  State<NewExpense> createState() => _NewExpenseState();
}

class _NewExpenseState extends State<NewExpense> {
  final titlecontroller = TextEditingController();
  final amountcontroller = TextEditingController();
  DateTime? pickdDate;
  @override
  void dispose() {
    super.dispose();
    titlecontroller.dispose();
    amountcontroller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          TextField(
            controller: titlecontroller,
            maxLength: 50,
            decoration: const InputDecoration(
              label: Text("enter title of the item"),
              suffix: Icon(Icons.local_grocery_store_sharp),
            ),
          ),
          TextField(
            controller: amountcontroller,
            maxLength: 50,
            keyboardType: TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(
              label: Text("enter the price"),
              suffix: Text("DA"),
            ),
          ),
          Row(
            children: [
              IconButton(
                onPressed: () async {
                  final now = DateTime.now();
                  final firstdate = DateTime(now.year - 1, now.month, now.day);
                  final DateTime? pickeddate = await showDatePicker(
                    context: context,
                    initialDate: pickdDate ?? now,
                    firstDate: firstdate,
                    lastDate: now,
                  );
                  if (pickeddate == null) return;
                  setState(() {
                    pickdDate = pickeddate;
                  });
                },
                icon: Icon(Icons.calendar_month),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  pickdDate == null
                      ? 'No date chosen'
                      : '${pickdDate!.year}-${pickdDate!.month.toString().padLeft(2, '0')}-${pickdDate!.day.toString().padLeft(2, '0')}',
                ),
              ),
            ],
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text("cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              final enteredTitle = titlecontroller.text.trim();
              final enteredAmount = double.tryParse(amountcontroller.text);
              final List<String> errors = [];
              if (enteredTitle.isEmpty) {
                errors.add('Please enter a title.');
              }
              if (enteredAmount == null || enteredAmount <= 0) {
                errors.add('Please enter a valid amount greater than 0.');
              }
              if (pickdDate == null) {
                errors.add('Please pick a date.');
              }

              if (errors.isNotEmpty) {
                showDialog(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    title: const Text('Invalid input'),
                    content: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: errors.map((e) => Text('• $e')).toList(),
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.of(ctx).pop(),
                        child: const Text('OK'),
                      )
                    ],
                  ),
                );
                return;
              }

              final expense = Expense(
                itemName: enteredTitle,
                amount: enteredAmount!,
                date: pickdDate!,
                category: Category.needs,
              );
              widget.onaddexpense(expense);
              Navigator.pop(context);
            },
            child: Text("Save expense"),
          ),
        ],
      ),
    );
  }
}
