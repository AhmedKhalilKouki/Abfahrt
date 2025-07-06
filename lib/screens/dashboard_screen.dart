import 'package:flutter/material.dart';
import 'package:pie_chart/pie_chart.dart';
import 'package:abfahrt/screens/user_repository.dart';

import 'calendar_screen.dart';
import 'quiz_screen.dart';
import 'payment_screen.dart';
import 'progress_screen.dart';
import 'settings_screen.dart';

final Map<String, double> dataMap = {
  "Richtig": 65,
  "Falsch": 25,
  "Unbeantwortet": 10,
};

// ** CONVERT TO STATEFULWIDGET **
class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  String _welcomeMessage = "Willkommen bei Abfahrt";

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  // ** FETCH USER DATA WHEN SCREEN LOADS **
  void _loadUserData() {
    final user = UserRepository.lastLoggedInUser;
    if (user != null && user['firstName'] != null) {
      setState(() {
        _welcomeMessage = "Willkommen, ${user['firstName']}";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_welcomeMessage),
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SettingsScreen()),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Fortschrittsübersicht",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const Text("Bleib dran!"),
            const SizedBox(height: 12),
            Row(
              children: [
                _buildProgressCard("Theorie abgeschlossen", "75%", "+5%"),
                _buildProgressCard("Fahrstunden", "10/20", "+1"),
                _buildProgressCard("Strähne", "3 Tage", ""),
              ],
            ),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ProgressScreen(),
                    ),
                  );
                },
                child: const Text("Details anzeigen ➤"),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const QuizScreen()),
                );
              },
              child: const Text("Theorie-Quiz starten"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.black,
                side: const BorderSide(color: Colors.black),
                minimumSize: const Size.fromHeight(48),
              ),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const CalendarScreen(),
                  ),
                );
              },
              child: const Text("Fahrstunde buchen"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.black,
                side: const BorderSide(color: Colors.black),
                minimumSize: const Size.fromHeight(48),
              ),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ProgressScreen(),
                  ),
                );
              },
              child: const Text("Fortschritt anzeigen"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.black,
                side: const BorderSide(color: Colors.black),
                minimumSize: const Size.fromHeight(48),
              ),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const CalendarScreen(),
                  ),
                );
              },
              child: const Text("Kalender anzeigen"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.black,
                side: const BorderSide(color: Colors.black),
                minimumSize: const Size.fromHeight(48),
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              "Theorie-Lernfortschritt",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const Text("Abgeschlossen"),
            const SizedBox(height: 8),
            Container(
              height: 160,
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(8),
              ),
              child: PieChart(
                dataMap: dataMap,
                chartRadius: 120,
                chartType: ChartType.disc,
                chartValuesOptions: const ChartValuesOptions(
                  showChartValues: true,
                  showChartValuesInPercentage: true,
                  showChartValueBackground: false,
                ),
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              "Tipp des Tages",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Bleib konzentriert!",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 4),
                  Text(
                      "Mach Pausen bei der Vorbereitung auf deine Theorieprüfung."),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: 0,
        selectedItemColor: Theme.of(context).primaryColor,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          if (index == 0) return;

          switch (index) {
            case 1:
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const QuizScreen()),
              );
              break;
            case 2:
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const CalendarScreen()),
              );
              break;
            case 3:
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ProgressScreen()),
              );
              break;
            case 4:
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const PaymentScreen()),
              );
              break;
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Startseite"),
          BottomNavigationBarItem(icon: Icon(Icons.school), label: "Theorie"),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_today),
            label: "Kalender",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart),
            label: "Fortschritt",
          ),
          BottomNavigationBarItem(
              icon: Icon(Icons.payment), label: "Zahlungen"),
        ],
      ),
    );
  }
}

Widget _buildProgressCard(String title, String value, String change) {
  return Expanded(
    child: Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            if (change.isNotEmpty)
              Text(change, style: const TextStyle(color: Colors.green)),
          ],
        ),
      ),
    ),
  );
}
