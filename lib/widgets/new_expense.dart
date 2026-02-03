import 'package:expense_tracker/models/expense.dart';
import 'package:flutter/material.dart';

class NewExpense extends StatefulWidget {
  const NewExpense(this.addExpense, {super.key});
  final void Function(Expense) addExpense;
  @override
  State<NewExpense> createState() {
    return _NewExpenseState();
  }
}

class _NewExpenseState extends State<NewExpense> {
  final _titlecontroller = TextEditingController();
  final _amountcontroller = TextEditingController();
  DateTime? _selectedDate;
  Category _selectedCategory = Category.food;

  void _presentDatePicker() async {
    final now = DateTime.now();
    final fd = DateTime(now.year - 1, now.month, now.day);
    final datevalue = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: fd,
      lastDate: now,
    );
    setState(() {
      _selectedDate = datevalue;
    });
  }

  void _submitExpense() {
    final enteredAmount = double.tryParse(_amountcontroller.text);
    if (_titlecontroller.text.trim().isEmpty ||
        (enteredAmount == null || enteredAmount <= 0) ||
        _selectedDate == null) {
      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text("Invalid Input"),
          content: const Text(
            "Please Make Sure a  Valid Title, Amount or Date was entered",
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(ctx);
              },
              child: const Text('Okay'),
            ),
          ],
        ),
      );
      return;
    }
    Expense expenseObj = Expense(
      title: _titlecontroller.text,
      amount: enteredAmount,
      date: _selectedDate!,
      category: _selectedCategory,
    );
    widget.addExpense(expenseObj);
    Navigator.pop(context);
  }

  @override
  void dispose() {
    _amountcontroller.dispose();
    _titlecontroller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.fromLTRB(16, 48, 16, 16),
        child: Column(
          children: [
            TextField(
              style: Theme.of(context).textTheme.titleSmall,
              controller: _titlecontroller,
              maxLength: 50,
              decoration:InputDecoration(
                label: Text(
                  style: Theme.of(context).textTheme.titleSmall,
                  "Title",
                ),
              ),
            ),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    style: Theme.of(context).textTheme.titleSmall,
                    keyboardType: TextInputType.number,
                    controller: _amountcontroller,
                    maxLength: 10,
                    decoration: InputDecoration(
                      // filled: true,
                      prefixText: '₹ ',
                      label: Text(
                        style: Theme.of(context).textTheme.titleSmall,
                        "Amount",
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        style: Theme.of(context).textTheme.titleSmall,
                        _selectedDate == null
                            ? formatter.format(DateTime.now())
                            : formatter.format(_selectedDate!),
                      ),
                      IconButton(
                        onPressed: _presentDatePicker,
                        icon: const Icon(Icons.calendar_month_outlined),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Row(
              children: [
                Expanded(
                  child: DropdownButton(
                    value: _selectedCategory,
                    items: Category.values
                        .map(
                          (category) => DropdownMenuItem(
                            value: category,
                            child: Text(
                              style: Theme.of(context).textTheme.titleSmall,
                              category.name.toUpperCase(),
                            ),
                          ),
                        )
                        .toList(),
                    onChanged: (value) {
                      if (value == null) {
                        return;
                      }
                      setState(() {
                        _selectedCategory = value;
                      });
                    },
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text("Cancel"),
                ),
                ElevatedButton(
                  onPressed: _submitExpense,
                  child: const Text("Save Expense"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
