import 'package:flutter/material.dart';
import 'package:w10_small_homework/ui/expense_screen.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: ExpenseScreen(),
  ));
  
  // Expense e1 = Expense(
  //   amount: 10,
  //   title: "piano",
  //   category: Category.leisure,
  //   date: DateTime.now(),
  // );

  // print(e1);
}
