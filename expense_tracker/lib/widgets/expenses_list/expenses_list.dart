import 'package:expense_tracker/models/expense.dart';
import 'package:expense_tracker/widgets/expenses_list/expense_item.dart';
import 'package:flutter/material.dart';

class ExpensesList extends StatelessWidget {
  final List<Expense> expenses;
  final Function(Expense expense) onRemoveExpense;

  const ExpensesList({super.key, required this.expenses, required this.onRemoveExpense});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: expenses.length, // Count of expenses
      itemBuilder: (ctx, index) {
        final expense = expenses[index];
        return ListTile(
          title: Dismissible(
            key: ValueKey(expense.id),
            onDismissed: (direction) {
              onRemoveExpense(expense); // Call the remove function when dismissed
            },
            child: ExpenseItem(expense: expense)),
          // subtitle: Text('${expense.amount} - ${expense.date.toLocal()}'),
        );
      },
    );
  }
}