import 'package:flutter/material.dart';

void main() {
  runApp(const ExpenseApp());
}

class ExpenseApp extends StatelessWidget {
  const ExpenseApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(home: ExpenseHome());
}

class ExpenseHome extends StatefulWidget {
  @override
  State<ExpenseHome> createState() => _ExpenseHomeState();
}

class _ExpenseHomeState extends State<ExpenseHome> {
  final TextEditingController description = TextEditingController();
  final TextEditingController amount = TextEditingController();
  final List<Map<String, dynamic>> Expenses = [];

  void addExpense() {
    final descriptionInput = description.text.trim();
    final amountInput = double.tryParse(amount.text) ?? 0;
    if (descriptionInput.isNotEmpty && amountInput > 0) {
      setState(() {
        Expenses.add({"Description": descriptionInput, "Amount": amountInput});
      });
      description.clear();
      amount.clear();
    }
  }

  double getTotalExpense() {
    double total = 0;
    for(var item in Expenses) {
      total += (item['Amount'] ?? 0);
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Expense Tracker"),
        backgroundColor: Colors.teal,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: TextField(
              controller: description,
              decoration: InputDecoration(
                labelText: "Description",
                labelStyle: const TextStyle(fontSize: 18),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                filled: true,
                fillColor: Colors.white,
              ),
              style: const TextStyle(fontSize: 18),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: TextField(
              controller: amount,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Amount",
                labelStyle: const TextStyle(fontSize: 18),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                filled: true,
                fillColor: Colors.white,
              ),
              style: const TextStyle(fontSize: 18),
            ),
          ),
          ElevatedButton(
            onPressed: addExpense,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.teal,
              padding: const EdgeInsets.symmetric(
                vertical: 17, horizontal: 30
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Text(
              "Add Expense",
              style: TextStyle(
                fontSize: 18, color: Colors.white),
              ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: Expenses.length,
              itemBuilder: (context, index) => ListTile(
                title: Text(Expenses[index]['Description'] ?? "",
                style: const TextStyle(
                  fontSize: 20, fontWeight: FontWeight.bold
                ),
                ),
                trailing: Text(
                  "₹. ${Expenses[index]['Amount'].toString()}",
                  style: const TextStyle(fontSize: 18),
                ),
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            margin: EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Colors.tealAccent,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              "Total :₹ ${getTotalExpense().toStringAsFixed(0)}",
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: Colors.black,
              ),
            ),
          )
        ],
      ),
    );
  }
}
