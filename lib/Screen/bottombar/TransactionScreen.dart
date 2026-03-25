import 'package:expense_manager/Screen/Model/transaction_model.dart';
import 'package:expense_manager/Screen/Services/services.dart';
import 'package:expense_manager/blogs/tabbar/Tabbar.dart';
import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

class transactionScreen extends StatefulWidget {
  const transactionScreen({super.key});

  @override
  State<transactionScreen> createState() => _transactionScreenState();
}

class _transactionScreenState extends State<transactionScreen> {
  List<TransactionModel> transactions = [];

  final titleController = TextEditingController();
  final amountController = TextEditingController();
  String selectedType = "income";

  @override
  void initState() {
    super.initState();
    loadTransactions();
  }

  Future<void> loadTransactions() async {
    final data = await TransactionService.getTransactions();
    setState(() {
      transactions = data.reversed.toList();
    });
  }

  Future<void> addTransaction() async {
    if (titleController.text.isEmpty || amountController.text.isEmpty) return;

    final transaction = TransactionModel(
      id: const Uuid().v4(),
      title: titleController.text,
      amount: double.parse(amountController.text),
      type: selectedType,
      date: DateTime.now(),
    );

    await TransactionService.saveTransaction(transaction);

    titleController.clear();
    amountController.clear();

    loadTransactions();
  }

  Future<void> deleteTransaction(String id) async {
    final data = await TransactionService.getTransactions();
    data.removeWhere((t) => t.id == id);
    await TransactionService.clearAll();

    for (var t in data) {
      await TransactionService.saveTransaction(t);
    }

    loadTransactions();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Transactions")),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                TextField(
                  controller: titleController,
                  decoration: const InputDecoration(labelText: "Title"),
                ),
                TextField(
                  controller: amountController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: "Amount"),
                ),
                DropdownButton<String>(
                  value: selectedType,
                  items: const [
                    DropdownMenuItem(value: "income", child: Text("Income")),
                    DropdownMenuItem(value: "expense", child: Text("Expense")),
                  ],
                  onChanged: (value) {
                    setState(() {
                      selectedType = value!;
                    });
                  },
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton(
                      onPressed: addTransaction,
                      child: const Text("Add Transaction"),
                    ),
                    TextButton.icon(
                      onPressed: () {
                        Navigator.push(
                          context,
                          PageRouteBuilder(
                            pageBuilder: (context, animation, secondaryAnimation) => const AdvancedTabbar(),
                            transitionsBuilder: (context, animation, secondaryAnimation, child) {
                              const begin = Offset(1.0, 0.0);
                              const end = Offset.zero;
                              const curve = Curves.easeInOutQuart;

                              var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));

                              return SlideTransition(
                                position: animation.drive(tween),
                                child: FadeTransition(
                                  opacity: animation,
                                  child: child,
                                ),
                              );
                            },
                            transitionDuration: const Duration(milliseconds: 600),
                          ),
                        );
                      },
                      icon: const Icon(Icons.chrome_reader_mode, color: Colors.blueAccent),
                      label: const Text("View Blogs", style: TextStyle(color: Colors.blueAccent, fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const Divider(),
          Expanded(
            child: ListView.builder(
              itemCount: transactions.length,
              itemBuilder: (context, index) {
                final t = transactions[index];

                return Card(
                  child: ListTile(
                    title: Text(t.title),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          "₹ ${t.amount}",
                          style: TextStyle(
                              color: t.type == "income" ? Colors.green : Colors.red),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () {
                            deleteTransaction(t.id);
                          },
                        )
                      ],
                    ),
                  ),
                );
              },
            ),
          )
        ],
      ),
    );
  }
}
