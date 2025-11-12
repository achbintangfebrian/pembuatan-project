import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';

void main() {
  runApp(const SmartChickenFeederApp());
}

class SmartChickenFeederApp extends StatelessWidget {
  const SmartChickenFeederApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smart Chicken Feeder',
      theme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        useMaterial3: true,
      ),
      debugShowCheckedModeBanner: false,
      home: const MainScreen(),
    );
  }
}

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

//
// LOGIN PAGE
//
class LoginPage extends StatelessWidget {
  final VoidCallback onLogin;
  const LoginPage({super.key, required this.onLogin});

  @override
  Widget build(BuildContext context) {
    final username = TextEditingController();
    final password = TextEditingController();

    return Scaffold(
      backgroundColor: Colors.indigo.shade50,
      body: Center(
        child: Card(
          elevation: 6,
          margin: const EdgeInsets.all(20),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: SizedBox(
              width: 350,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.pets, color: Colors.indigo, size: 60),
                  const SizedBox(height: 10),
                  const Text('Login Admin/Peternak',
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                  const SizedBox(height: 20),
                  TextField(
                    controller: username,
                    decoration: const InputDecoration(
                        labelText: 'Username', border: OutlineInputBorder()),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: password,
                    obscureText: true,
                    decoration: const InputDecoration(
                        labelText: 'Password', border: OutlineInputBorder()),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton.icon(
                    onPressed: () {
                      if (username.text == 'admin' &&
                          password.text == '1234') {
                        onLogin();
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Username atau password salah'),
                          ),
                        );
                      }
                    },
                    icon: const Icon(Icons.login),
                    label: const Text('Masuk'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

//
// DASHBOARD PAGE
//
class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final weight = 2450;
    final lastUpdate = DateTime.now().subtract(const Duration(minutes: 3));
    final online = true;

    final dummyEvents = List.generate(
      7,
      (i) => {
        "date": DateTime.now().subtract(Duration(days: i)),
        "dispensed": (30 + (i * 5)),
      },
    ).reversed.toList();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: StatusCard(
                    weight: weight, lastUpdate: lastUpdate, online: online),
              ),
              const SizedBox(width: 16),
              const Expanded(child: QuickActionCard()),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(flex: 1, child: FeedChart(events: dummyEvents)),
              const SizedBox(width: 16),
              const Expanded(flex: 1, child: EventList()),
            ],
          )
        ],
      ),
    );
  }
}

class StatusCard extends StatelessWidget {
  final int weight;
  final DateTime lastUpdate;
  final bool online;
  const StatusCard(
      {super.key,
      required this.weight,
      required this.lastUpdate,
      required this.online});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(17),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch, 
        children: [
          const Text('🐔 Monitoring Real-Time',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 8),
          // Row(
          //   children: [
          //     Icon(Icons.food_bank,
          //         size: 40, color: online ? Colors.green : Colors.grey),
          //     const SizedBox(width: 10),
          //     Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          //       Text('$weight gram',
          //           style: const TextStyle(
          //               fontSize: 22, fontWeight: FontWeight.bold)),
          //       Text('Update: ${DateFormat('HH:mm').format(lastUpdate)}'),
          //     ]),
          //   ],
          // ),
          // const SizedBox(height: 12),
          // LinearProgressIndicator(
          //   value: (weight / 5000).clamp(0.0, 1.0),
          //   backgroundColor: Colors.grey.shade200,
          //   color: Colors.indigo,
          // ),
          // const SizedBox(height: 8),
          // Chip(
          //   label: Text(online ? 'Online' : 'Offline'),
          //   backgroundColor:
          //       online ? Colors.green.shade100 : Colors.grey.shade300,
          // ),
        ]),
      ),
    );
  }
}

class QuickActionCard extends StatelessWidget {
  const QuickActionCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text('⚙️ Kontrol Manual',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 8),
          // ElevatedButton.icon(
          //   icon: const Icon(Icons.play_arrow),
          //   label: const Text('Beri Pakan Sekarang (30g)'),
          //   onPressed: () {
          //     ScaffoldMessenger.of(context).showSnackBar(
          //       const SnackBar(content: Text('Simulasi: memberi pakan 30g')),
          //     );
          //   },
          // ),
          // const SizedBox(height: 8),
          // ElevatedButton.icon(
          //   icon: const Icon(Icons.tune),
          //   style:
          //       ElevatedButton.styleFrom(backgroundColor: Colors.orangeAccent),
          //   label: const Text('Atur Jumlah Manual'),
          //   onPressed: () async {
          //     int gram = 30;
          //     await showDialog(
          //       context: context,
          //       builder: (ctx) => AlertDialog(
          //         title: const Text('Atur Jumlah Pakan'),
          //         content: StatefulBuilder(
          //           builder: (ctx, setState) => Column(
          //             mainAxisSize: MainAxisSize.min,
          //             children: [
          //               Slider(
          //                 value: gram.toDouble(),
          //                 min: 5,
          //                 max: 100,
          //                 divisions: 19,
          //                 label: '$gram g',
          //                 onChanged: (val) => setState(() => gram = val.toInt()),
          //               ),
          //               Text('$gram gram'),
          //             ],
          //           ),
          //         ),
          //         actions: [
          //           TextButton(
          //               onPressed: () => Navigator.pop(ctx),
          //               child: const Text('Batal')),
          //           ElevatedButton(
          //             onPressed: () {
          //               Navigator.pop(ctx);
          //               ScaffoldMessenger.of(context).showSnackBar(
          //                 SnackBar(
          //                     content:
          //                         Text('Simulasi: memberi pakan $gram gram')),
          //               );
          //             },
          //             child: const Text('Kirim'),
          //           ),
          //         ],
          //       ),
          //     );
          //   },
          // ),
        ]),
      ),
    );
  }
}

//
// GRAFIK & RIWAYAT
//
class FeedChart extends StatelessWidget {
  final List<Map<String, dynamic>> events;
  const FeedChart({super.key, required this.events});

  @override
  Widget build(BuildContext context) {
    final spots = events
        .asMap()
        .entries
        .map((e) =>
            FlSpot(e.key.toDouble(), (e.value["dispensed"] as num).toDouble()))
        .toList();

    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text('📊 Grafik Konsumsi',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 8),
          // SizedBox(
          //   height: 220,
          //   child: LineChart(
          //     LineChartData(
          //       minY: 0,
          //       maxY: 100,
          //       gridData: FlGridData(show: true),
          //       borderData: FlBorderData(show: false),
          //       titlesData: FlTitlesData(
          //         bottomTitles: AxisTitles(
          //           sideTitles: SideTitles(
          //             showTitles: true,
          //             reservedSize: 28,
          //             getTitlesWidget: (value, meta) {
          //               final i = value.toInt();
          //               if (i < 0 || i >= events.length) {
          //                 return const SizedBox();
          //               }
          //               final date = events[i]["date"] as DateTime;
          //               return Text(DateFormat('MM-dd').format(date),
          //                   style: const TextStyle(fontSize: 10));
          //             },
          //           ),
          //         ),
          //         leftTitles:
          //             AxisTitles(sideTitles: SideTitles(showTitles: true)),
          //       ),
          //       lineBarsData: [
          //         LineChartBarData(
          //           spots: spots,
          //           isCurved: true,
          //           color: Colors.indigo,
          //           barWidth: 3,
          //           dotData: FlDotData(show: true),
          //         ),
          //       ],
          //     ),
          //   ),
          // ),
        ]),
      ),
    );
  }
}

class EventList extends StatelessWidget {
  const EventList({super.key});

  @override
  Widget build(BuildContext context) {
    final dummyList = List.generate(
      5,
      (i) => {
        "tanggal": DateTime.now().subtract(Duration(hours: i * 6)),
        "jumlah": 30 + i * 5,
      },
    );

    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            const Text('📄 Riwayat Aktivitas',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 8),
            // SizedBox(
            //   height: 300,
            //   child: ListView.builder(
            //     itemCount: dummyList.length,
            //     itemBuilder: (context, i) {
            //       final e = dummyList[i];
            //       return ListTile(
            //         leading:
            //             const Icon(Icons.check_circle, color: Colors.green),
            //         title: Text('${e["jumlah"]} gram'),
            //         subtitle: Text(
            //           DateFormat('dd MMM yyyy HH:mm').format(
            //             DateTime.parse(e["tanggal"].toString()),
            //           ),
            //         ),
            //       );
            //     },
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}

//
// JADWAL & PENGATURAN
//
class SchedulePage extends StatelessWidget {
  const SchedulePage({super.key});

  @override
  Widget build(BuildContext context) {
    final schedules = [
      {"time": "07:00", "amount": "30g"},
      {"time": "12:00", "amount": "40g"},
      {"time": "18:00", "amount": "30g"},
    ];

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          const Text('⏰ Penjadwalan Pakan',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          const SizedBox(height: 12),
          // Expanded(
          //   child: ListView.builder(
          //     itemCount: schedules.length,
          //     itemBuilder: (ctx, i) {
          //       final s = schedules[i];
          //       return Card(
          //         child: ListTile(
          //           leading: const Icon(Icons.alarm),
          //           title: Text(s["time"]!),
          //           trailing: Text(s["amount"]!),
          //         ),
          //       );
          //     },
          //   ),
          // ),
        ],
      ),
    );
  }
}
