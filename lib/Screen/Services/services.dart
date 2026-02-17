import 'package:expense_manager/Screen/Model/transaction_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

//Har logged-in user ke liye alag transaction list store karna.
//  Data persist karna locally.
class TransactionService {
  
  static Future<String> _getUserKey() async {
    final prefs = await SharedPreferences.getInstance();
    // Get the logged-in user's email to create a unique key for their transactions
    String email = prefs.getString('user_email') ?? 'default_user';
    return "transactions_$email";
  }

  static Future<void> saveTransaction(TransactionModel transaction) async {
    final prefs = await SharedPreferences.getInstance();
    final String key = await _getUserKey();
    final List<String> existingData = prefs.getStringList(key) ?? [];

    existingData.add(transaction.toJson());

    await prefs.setStringList(key, existingData);
  }

  static Future<List<TransactionModel>> getTransactions() async {
    final prefs = await SharedPreferences.getInstance();
    final String key = await _getUserKey();
    final List<String> data = prefs.getStringList(key) ?? [];

    return data.map((e) => TransactionModel.fromJson(e)).toList();
  }

  static Future<void> clearAll() async {
    final prefs = await SharedPreferences.getInstance();
    final String key = await _getUserKey();
    await prefs.remove(key);
  }
}
