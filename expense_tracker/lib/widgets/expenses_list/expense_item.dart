import 'package:expense_tracker/models/expense.dart';
import 'package:flutter/material.dart';

class ExpenseItem extends StatelessWidget {

  const ExpenseItem({super.key, required this.expense});
  final Expense expense;

  @override
  Widget build(BuildContext context) {
    return Card(

      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 20.0,
          vertical: 16.0,
        ),
        child: Column(
          children: [
            Text(expense.title),
            const SizedBox(height: 8.0),
            Row(
              children: [
                Text('\$${expense.amount.toStringAsFixed(2)}'), // Displaying the amount with two decimal places
                const Spacer(), // This will push the date to the right
                Row(
                  children: [
                    Icon(categoryIcons[expense.category]), // Using the category icon
                    const SizedBox(width: 8.0), // Spacing between icon and date
                    Text(expense.formattedDate), // Displaying only the date part
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}