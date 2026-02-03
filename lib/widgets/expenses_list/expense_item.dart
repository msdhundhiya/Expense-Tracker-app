import 'package:expense_tracker/models/expense.dart';
import 'package:flutter/material.dart';

class ExpenseItem extends StatelessWidget {
  const ExpenseItem({super.key, required this.expense});
  final Expense expense;
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(8, 4, 10, 4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(style: Theme.of(context).textTheme.titleLarge, expense.title),
            const SizedBox(height: 4),
            Row(
              children: [
                Text(
                  style: const TextStyle().copyWith(
                        color: Theme.of(context).colorScheme.onSecondaryContainer
                      ),
                  '₹ ${expense.amount.toStringAsFixed(2)}',
                ),
                const Spacer(),
                Row(
                  children: [
                    Icon(
                    color: Theme.of(context).colorScheme.onPrimaryContainer,
                      categoryIcons[expense.category]),
                    const SizedBox(width: 8),
                    Text(
                      style: const TextStyle().copyWith(
                        color: Theme.of(context).colorScheme.onPrimaryContainer
                      ),
                      expense.formattedDate,
                    ),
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
