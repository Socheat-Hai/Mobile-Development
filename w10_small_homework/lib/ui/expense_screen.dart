
import 'package:flutter/material.dart';
import 'package:w10_small_homework/models/expense.dart';
import 'package:w10_small_homework/ui/expense_card.dart';

class ExpenseScreen extends StatefulWidget {
  const ExpenseScreen({super.key});

  @override
  State<ExpenseScreen> createState() => _ExpenseScreenState();
}

class _ExpenseScreenState extends State<ExpenseScreen> {

  final List<Expense> _allExpense = [
    Expense(title: 'Cinema', amount: 15.69, date: DateTime.now(), category: Category.leisure),
    Expense(title: 'Salad', amount: 15.59, date: DateTime.now(), category: Category.food),
    Expense(title: 'Guitar', amount: 22.55, date: DateTime.now(), category: Category.leisure)
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[200],
      appBar: AppBar(
        backgroundColor: Colors.blue[500],
        title: const Text('My Best Expense Card'),
      ),
      body: ListView.builder(
        itemCount: _allExpense.length,
        itemBuilder: (context, index) => ExpenseCard(expense: _allExpense[index])
      ),
    );
  }
}