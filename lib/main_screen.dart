import 'package:flutter/material.dart';
import 'login_page.dart';
import 'dashboard_page.dart';
import 'schedule_page.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});
  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _index = 0;
  bool _loggedIn = false;

  final _pages = const [
    DashboardPage(),
    SchedulePage(),
    // HistoryPage(),
  
  ];

  @override
  Widget build(BuildContext context) {
    if (!_loggedIn) {
      return LoginPage(onLogin: () => setState(() => _loggedIn = true));
    }

    return Scaffold(
      body: Row(
        children: [
          // =============================
          // SIDEBAR NAVIGATION
          // =============================
          NavigationRail(
            backgroundColor: Colors.white,
            selectedIndex: _index,
            onDestinationSelected: (i) => setState(() => _index = i),
            labelType: NavigationRailLabelType.all,
            elevation: 5,
            minWidth: 72,
            leading: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                children: const [
                  const Text('🐔',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 40)),
                  
                  Text(
                    "Smart Feeder",
                    style: TextStyle(
                        fontWeight: FontWeight.bold, color: Colors.indigo),
                  ),
                ],
              ),
            ),
            destinations: const [
              NavigationRailDestination(
                icon: Icon(Icons.dashboard_outlined),
                selectedIcon: Icon(Icons.dashboard, color: Colors.indigo),
                label: Text('Dashboard'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.schedule_outlined),
                selectedIcon: Icon(Icons.schedule, color: Colors.indigo),
                label: Text('Jadwal'),
              ),
              // NavigationRailDestination(
              //   icon: Icon(Icons.history_outlined),
              //   selectedIcon: Icon(Icons.history, color: Colors.indigo),
              //   label: Text('Riwayat'),
              // ),
             
            ],
          ),

          // =============================
          // KONTEN HALAMAN
          // =============================
          Expanded(
            child: Scaffold(
              appBar: AppBar(
                title: Text(
                  ['Dashboard', 'Jadwal', 'Riwayat'][_index],
                ),
                actions: [
                  IconButton(
                    icon: const Icon(Icons.notifications),
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('🔔 Stok pakan hampir habis (20%)!'),
                        ),
                      );
                    },
                  ),
                  IconButton(
                    icon: const Icon(Icons.logout),
                    onPressed: () =>
                        setState(() => _loggedIn = false), // Logout
                  ),
                ],
              ),
              body: _pages[_index],
            ),
          ),
        ],
      ),
    );
  }
}
