import 'package:expense_manager/Screen/Services/services.dart';
import 'package:flutter/material.dart';

class ReportScreen extends StatefulWidget {
  const ReportScreen({super.key});

  @override
  State<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends State<ReportScreen> {

  double monthlyIncome = 0;
  double monthlyExpense = 0;

  @override
  void initState() {
    super.initState();
    calculateReport();
  }

  Future<void> calculateReport() async {
    final data = await TransactionService.getTransactions();
    final now = DateTime.now();

    double income = 0;
    double expense = 0;

    for (var t in data) {
      if (t.date.month == now.month &&
          t.date.year == now.year) {

        if (t.type == "income") {
          income += t.amount;
        } else {
          expense += t.amount;
        }
      }
    }

    setState(() {
      monthlyIncome = income;
      monthlyExpense = expense;
    });
  }

  @override
  Widget build(BuildContext context) {
    double balance = monthlyIncome - monthlyExpense;

    return Scaffold(
      appBar: AppBar(title: const Text("Monthly Report")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            Card(
              child: ListTile(
                title: const Text("Monthly Income"),
                trailing: Text("₹ $monthlyIncome",
                    style: const TextStyle(color: Colors.green)),
              ),
            ),

            Card(
              child: ListTile(
                title: const Text("Monthly Expense"),
                trailing: Text("₹ $monthlyExpense",
                    style: const TextStyle(color: Colors.red)),
              ),
            ),

            Card(
              child: ListTile(
                title: const Text("Monthly Balance"),
                trailing: Text("₹ $balance",
                    style: const TextStyle(
                        fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
