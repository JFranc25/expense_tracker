import 'package:flutter/material.dart';
import 'package:expense_tracker/models/expense.dart';
import 'package:expense_tracker/widgets/expenses_list/expense_list.dart';
import 'package:expense_tracker/widgets/new_expense.dart';

class Expenses extends StatefulWidget {
  const Expenses({super.key});
  @override
  State<Expenses> createState() => _ExpensesState();
}
class _ExpensesState extends State<Expenses> {
  final List<Expense> _registeredExpenses = [
    Expense(
      title: 'Cheeseburger',
      amount: 11.99,
      date: DateTime.now(),
      category: Category.food,
    ),
    Expense(
      title: 'Flutter Course',
      amount: 19.99,
      date: DateTime.now(),
      category: Category.work,
    ),
  ];

  void _openAddExpenseOverlay() {
    showModalBottomSheet(isScrollControlled: true, context: context,
      builder: (ctx) => NewExpense(onAddExpense: _addExpense));
  }
  void _addExpense(Expense expense) {
    setState(() { _registeredExpenses.add(expense); });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text('Expense Tracker'), actions: [
      IconButton(onPressed: _openAddExpenseOverlay, icon: const Icon(Icons.add))]),
      body: Column(children: [const Text('Chart'),
        Expanded(child: ExpensesList(expenses: _registeredExpenses))]));
  }
}
