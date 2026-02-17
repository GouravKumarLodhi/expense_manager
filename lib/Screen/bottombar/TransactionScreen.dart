import 'package:expense_manager/Screen/Model/transaction_model.dart';
import 'package:expense_manager/Screen/Services/services.dart';
import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

class TransactionScreen extends StatefulWidget {
  const TransactionScreen({super.key});

  @override
  State<TransactionScreen> createState() => _TransactionScreenState();
}

class _TransactionScreenState extends State<TransactionScreen> {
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
      id: Uuid().v4(),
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
                ElevatedButton(
                  onPressed: addTransaction,
                  child: const Text("Add"),
                )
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
