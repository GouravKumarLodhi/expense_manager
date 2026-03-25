
import 'package:expense_manager/Screen/bottombar/%20ReportScreen.dart';
import 'package:expense_manager/Screen/bottombar/DashboardScreen.dart';
import 'package:expense_manager/Screen/bottombar/ProfileScreen.dart';
import 'package:expense_manager/Screen/bottombar/TransactionScreen.dart';
import 'package:expense_manager/blogs/About/about.dart';
import 'package:flutter/material.dart';


class bottombar extends StatefulWidget {
  const bottombar({super.key});

  @override
  State<bottombar> createState() => _bottombarState();
}

class _bottombarState extends State<bottombar> {

  int _currentIndex = 0;

  final List<Widget> _pages = const [
    ServicesPage(),
    TransactionScreen(),
    ReportScreen(),
    ProfileScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: "Dashboard",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.list_alt),
            label: "Transactions",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart),
            label: "service",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "about us",
          ),
        ],
      ),
    );
  }
}
