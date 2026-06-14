import 'package:flutter/material.dart';

import 'dashboard_page.dart';
import 'analytics_page.dart';
import 'alerts_page.dart';
import 'barn_view_page.dart';

class NavigationPage extends StatefulWidget {
  const NavigationPage({super.key});

  @override
  State<NavigationPage> createState() => _NavigationPageState();
}

class _NavigationPageState extends State<NavigationPage> {
  int selectedIndex = 0;

  final List<Widget> pages = [
    DashboardPage(),
    AnalyticsPage(),
    const AlertsPage(),
    const BarnViewPage(),
  ];

  void onItemTapped(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[selectedIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: onItemTapped,

       selectedItemColor: const Color(0xFFBC6C25),
        unselectedItemColor: Colors.grey,

        type: BottomNavigationBarType.fixed,

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.show_chart),
            label: 'Analytics',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.warning),
            label: 'Alerts',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.camera_alt),
            label: 'Barn View',
          ),
        ],
      ),
    );
  }
}