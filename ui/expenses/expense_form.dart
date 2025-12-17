import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../models/expense.dart';

class ExpenseForm extends StatefulWidget {
  const ExpenseForm({super.key});

  @override
  State<ExpenseForm> createState() => _ExpenseFormState();
}

class _ExpenseFormState extends State<ExpenseForm> {
  final titleControler = TextEditingController();
  final amountControler = TextEditingController();
  Category? selectedCategory;
  DateTime? selectedDate;

  @override
  void dispose() {
    super.dispose();
    titleControler.dispose();
    amountControler.dispose();
  }

  void showDatePickerModal() async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2050),
    );
    if (pickedDate != null) {
      setState(() {
        selectedDate = pickedDate;
      });
    }
  }

  void onCreatePressed() {
    String title = titleControler.text.trim();
    double? amount = double.tryParse(amountControler.text);

    if (title.isEmpty ||
        amount == null ||
        selectedCategory == null ||
        selectedDate == null) {
      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text('Invalid Input'),
          content: Text('Please fill all input'),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: Text('OK')),
          ],
        ),
      );
      return;
    }

    onCreate();
  }

  void onCreate() {
    Expense newExpense = Expense(
      title: titleControler.text,
      amount: double.parse(amountControler.text),
      date: DateTime.now(),
      category: selectedCategory!,
    );

    Navigator.pop<Expense>(context, newExpense);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: titleControler,
              decoration: InputDecoration(label: Text("Title")),
              maxLength: 50,
            ),
            SizedBox(height: 20),
            TextField(
              keyboardType: TextInputType.number,
              inputFormatters: <TextInputFormatter>[
                FilteringTextInputFormatter.digitsOnly,
              ],
              controller: amountControler,
              decoration: InputDecoration(
                label: Text("Amount"),
                prefix: Text('\$ '),
              ),
              maxLength: 50,
            ),
            SizedBox(height: 20),
            DropdownButton<Category>(
              value: selectedCategory,
              hint: Text('Select Category'),
              items: Category.values.map((category) {
                return DropdownMenuItem(
                  value: category,
                  child: Text(category.name.toUpperCase()),
                );
              }).toList(),
              onChanged: (Category? newValue) {
                setState(() {
                  selectedCategory = newValue;
                });
              },
            ),
            SizedBox(height: 20),
            Row(
              children: [
                Text(
                  selectedDate == null
                      ? 'No date selected'
                      : 'Date: ${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}',
                ),
                Spacer(),
                IconButton(
                  onPressed: showDatePickerModal,
                  icon: Icon(Icons.calendar_month),
                ),
              ],
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text("Cancel"),
                ),
                SizedBox(width: 20),
                ElevatedButton(
                  onPressed: onCreatePressed,
                  child: Text("Create"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class Dialog extends StatelessWidget {
  const Dialog({super.key});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: () => showDialog<String>(
        context: context,
        builder: (BuildContext context) => AlertDialog(
          title: const Text('AlertDialog Title'),
          content: const Text('AlertDialog description'),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.pop(context, 'Cancel'),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context, 'OK'),
              child: const Text('OK'),
            ),
          ],
        ),
      ),
      child: const Text('Show Dialog'),
    );
  }
}
