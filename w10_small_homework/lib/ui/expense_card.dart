
import 'package:flutter/material.dart';
import 'package:w10_small_homework/models/expense.dart';

class ExpenseCard extends StatelessWidget {
  const ExpenseCard({super.key, required this.expense});

  final Expense expense;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.only(bottom: 20),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(expense.title, style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 4),
            Text(expense.amount.toStringAsFixed(2))
          ],
        ),
      ),
    );
  }
}