import 'package:flutter/material.dart';
import 'Algo.dart';
import 'Intro.dart';
import 'FAQs.dart';
import 'signals.dart';
import 'Bridge.dart';

class AdvancedTabbar extends StatelessWidget {
  const AdvancedTabbar({super.key});

  /// 🔥 TAB DATA MODEL (easy to manage)
  static const List<_TabItem> tabs = [
    _TabItem(Icons.auto_stories_outlined, "Intro", Intro()),
    _TabItem(Icons.psychology_outlined, "Algo", AlgoTradingPage()),
    _TabItem(Icons.sensors, "Signals", SignalsPage()),
    _TabItem(Icons.compare_arrows, "Bridge", BridgePage()),
    _TabItem(Icons.quiz_outlined, "FAQs",SupportPage()),
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: tabs.length,
      child: Scaffold(
        backgroundColor: const Color(0xfff5f7fb),

        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
          title: const Text(
            "EXPENSE BLOGS",
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        body: Column(
          children: [
            _buildTabBar(),
            const SizedBox(height: 2),
            _buildTabView(),
          ],
        ),
      ),
    );
  }

  ///  TABBAR UI (separate function → reusable)
  Widget _buildTabBar() {
    return Container(

      child: Container(
        height: 58, // 👈 YAHAN CONTROL KARO (default ~72 hoti hai)
        margin: const EdgeInsets.all(12),
        padding: const EdgeInsets.symmetric(horizontal: 16),

        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            )
          ],
        ),

        child: TabBar(
          splashFactory: NoSplash.splashFactory, // 👈 ripple hatao
          overlayColor: MaterialStateProperty.all(Colors.transparent),

          indicatorSize: TabBarIndicatorSize.tab,

          indicatorPadding: const EdgeInsets.symmetric(
            horizontal: -6, // 👈 thoda wide
            vertical: 6,    // 👈 IMPORTANT (top-bottom equal)
          ),

          indicator: BoxDecoration(
            borderRadius: BorderRadius.circular(50),
            gradient: const LinearGradient(
              colors: [Color(0xff4facfe), Color(0xff00f2fe)],
            ),
          ),

          labelColor: Colors.white,
          unselectedLabelColor: Colors.black54,

          tabs: tabs.map((tab) {
            return Tab(
              height: 50, // 👈 FIX HEIGHT (very important)
              icon: Icon(tab.icon, size: 20),
              text: tab.title,
            );
          }).toList(),
        ),
      ),
    );
  }

  /// 🔥 TAB VIEW (separate → clean)
  Widget _buildTabView() {
    return Expanded(
      child: TabBarView(
        physics: const BouncingScrollPhysics(),
        children: tabs.map((tab) => tab.page).toList(),
      ),
    );
  }
}

/// 🔥 MODEL CLASS (best practice)
class _TabItem {
  final IconData icon;
  final String title;
  final Widget page;

  const _TabItem(this.icon, this.title, this.page);
}