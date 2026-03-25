import 'package:expense_manager/ContactUs/contactUs.dart';
import 'package:expense_manager/KYCForm/KYCform.dart';
import 'package:expense_manager/LearnPattern/LearnPattern.dart';
import 'package:expense_manager/PrivacyPolicy/Privacypolicy.dart';
import 'package:expense_manager/Screen/Services/services.dart';
import 'package:expense_manager/Screen/login.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String name = "";
  String email = "";

  @override
  void initState() {
    super.initState();
    loadUserData();
  }

  Future<void> loadUserData() async {
    final prefs = await SharedPreferences.getInstance();

    setState(() {
      name = prefs.getString("name") ?? "No Name";
      email = prefs.getString("email") ?? "No Email";
    });
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setBool("isLoggedIn", false);

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const Login()),
          (route) => false,
    );
  }

  Future<void> clearExpenseData() async {
    await TransactionService.clearAll();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("All Expense Data Cleared")),
    );
  }

  void _showFileName(String fileName) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("File: $fileName")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Profile")),
      body: SingleChildScrollView( // ✅ overflow safety
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              const CircleAvatar(
                radius: 50,
                child: Icon(Icons.person, size: 40),
              ),

              const SizedBox(height: 15),

              Text(
                name,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 5),

              Text(
                email,
                style: const TextStyle(color: Colors.grey),
              ),

              const SizedBox(height: 30),

              /// 🔥 BUTTON SECTION
              Column(
                children: [

                  /// 🔹 FIRST ROW
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => LearnPatternPage(),
                              ),
                            );
                          },
                          child: const Text("Learn Pattern"),
                        ),
                      ),
                      const SizedBox(width: 10),

                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => SupportPage(),
                              ),
                            );
                          },
                          child: const Text("Contact"),
                        ),
                      ),
                      const SizedBox(width: 10),

                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => KYCPage(),
                              ),
                            );
                          },
                          child: const Text("KYC"),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 15),

                  /// 🔹 SECOND ROW
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>PrivacyPolicyPage  (),
                              ),
                            );
                          },
                          child: const Text("KYC"),
                        ),
                      ),
                      const SizedBox(width: 10),

                      Expanded(
                        child: ElevatedButton(
                          onPressed: () => _showFileName("History"),
                          child: const Text("History"),
                        ),
                      ),
                      const SizedBox(width: 10),

                      Expanded(
                        child: ElevatedButton(
                          onPressed: () => _showFileName("Settings"),
                          child: const Text("Settings"),
                        ),
                      ),
                      const SizedBox(width: 10),

                      Expanded(
                        child: ElevatedButton(
                          onPressed: () => _showFileName("Help"),
                          child: const Text("Help"),
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 20),

              ListTile(
                leading: const Icon(Icons.delete, color: Colors.red),
                title: const Text("Clear All Expense Data"),
                onTap: clearExpenseData,
              ),

              ListTile(
                leading: const Icon(Icons.logout, color: Colors.blue),
                title: const Text("Logout"),
                onTap: logout,
              ),
            ],
          ),
        ),
      ),
    );
  }
}