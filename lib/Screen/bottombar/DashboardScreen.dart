import 'package:expense_manager/Screen/Model/transaction_model.dart';
import 'package:expense_manager/Screen/Services/services.dart';
import 'package:flutter/material.dart';


class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {

  List<TransactionModel> transactions = [];
  double totalIncome = 0;
  double totalExpense = 0;

  @override
  void initState() {
    super.initState();
    loadTransactions();
  }

  Future<void> loadTransactions() async {
    final data = await TransactionService.getTransactions();

    double income = 0;
    double expense = 0;

    for (var t in data) {
      if (t.type == "income") {
        income += t.amount;
      } else {
        expense += t.amount;
      }
    }

    setState(() {
      transactions = data.reversed.toList();
      totalIncome = income;
      totalExpense = expense;
    });
  }

  @override
  Widget build(BuildContext context) {
    double balance = totalIncome - totalExpense;

    return Scaffold(
      body: RefreshIndicator(
        onRefresh: loadTransactions,
        child: ListView(
          padding: const EdgeInsets.all(20),


          children: [
            const SizedBox(height: 40),
            const Text(

              "Dashboard",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold,

              ),
            ),

            const SizedBox(height: 15),

            Card(
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Text("Balance",
                        style: TextStyle(color: Colors.grey[700])),
                    const SizedBox(height: 5),
                    Text(
                      "₹ $balance",
                      style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Text("Income: ₹ $totalIncome",
                            style: const TextStyle(color: Colors.green)),
                        Text("Expense: ₹ $totalExpense",
                            style: const TextStyle(color: Colors.red)),
                      ],
                    )
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              "Recent Transactions",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),

            const SizedBox(height: 10),

            ...transactions.map((t) => Card(
              child: ListTile(
                title: Text(t.title),
                subtitle: Text(
                  "${t.date.day}/${t.date.month}/${t.date.year}",
                ),
                trailing: Text(
                  "₹ ${t.amount}",
                  style: TextStyle(
                    color: t.type == "income"
                        ? Colors.green
                        : Colors.red,
                  ),
                ),
              ),
            ))
          ],
        ),
      ),
    );
  }
}
