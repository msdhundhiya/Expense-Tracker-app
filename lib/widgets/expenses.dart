import 'package:expense_tracker/widgets/chart/chart.dart';
import 'package:expense_tracker/widgets/expenses_list/expenses_list.dart';
import 'package:expense_tracker/models/expense.dart';
import 'package:expense_tracker/widgets/new_expense.dart';
import 'package:flutter/material.dart';

class Expenses extends StatefulWidget {
  const Expenses({super.key});
  @override
  State<Expenses> createState() {
    return _ExpensesState();
  }
}

class _ExpensesState extends State<Expenses> {
  final List<Expense> _registeredExpense = [
    Expense(title: "Burger", amount: 20.99, date: DateTime.now(), category: Category.food)
  ];
  void addExpense(Expense Obj1) {
    setState(() {
      _registeredExpense.add(Obj1);
    });
  }

  void removeExpense(Expense Obj2) {
    final expenseIndex = _registeredExpense.indexOf(Obj2);
    setState(() {
      _registeredExpense.remove(Obj2);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        persist: false,
        duration: const Duration(seconds: 3),
        content: const Text("Expense Deleted"),
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () {
            setState(() {
              _registeredExpense.insert(expenseIndex, Obj2);
            });
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    Widget mainContent = const Center(
      child: Text("No Expense Found! Try Adding Some"),
    );
    if (_registeredExpense.isNotEmpty) {
      mainContent = ExpensesList(_registeredExpense, removeExpense);
    }
    return Scaffold(
      appBar: AppBar(
        title: const Text("Expense Tracker App"),
        actions: [
          IconButton(
            onPressed: () {
              showModalBottomSheet(
                isScrollControlled: true,
                context: context,
                builder: (ctx) => NewExpense(addExpense),
              );
            },
            icon: const Icon(Icons.add),
          ),
        ],
      ),
      body: Column(children: [
        Chart(expenses: _registeredExpense),
        Expanded(child: mainContent),
        ],
        ),
    );
  }
}
