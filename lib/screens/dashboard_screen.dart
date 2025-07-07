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
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.primary,
                foregroundColor: Colors.white,
                side: BorderSide(color: Theme.of(context).colorScheme.primary),
                minimumSize: const Size.fromHeight(48),
              ),
              child: const Text("Theorie-Quiz starten"),
            ),
            const SizedBox(height: 8),

            // ** THE FIX IS HERE **
            ElevatedButton(
              onPressed: () {
                // Navigate to the Calendar screen and tell it to open the dialog
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        const CalendarScreen(openDialogOnLoad: true),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.primary,
                foregroundColor: Colors.white,
                side: BorderSide(color: Theme.of(context).colorScheme.primary),
                minimumSize: const Size.fromHeight(48),
              ),
              child: const Text("Fahrstunde buchen"),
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
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.primary,
                foregroundColor: Colors.white,
                side: BorderSide(color: Theme.of(context).colorScheme.primary),
                minimumSize: const Size.fromHeight(48),
              ),
              child: const Text("Fortschritt anzeigen"),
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
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.primary,
                foregroundColor: Colors.white,
                side: BorderSide(color: Theme.of(context).colorScheme.primary),
                minimumSize: const Size.fromHeight(48),
              ),
              child: const Text("Kalender anzeigen"),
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
                  showChartValuesInPercentage: true,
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
              Navigator.pushReplacement(context,
                  MaterialPageRoute(builder: (context) => const QuizScreen()));
              break;
            case 2:
              Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const CalendarScreen()));
              break;
            case 3:
              Navigator.pushReplacement(context,
                  MaterialPageRoute(builder: (context) => ProgressScreen()));
              break;
            case 4:
              Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const PaymentScreen()));
              break;
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Startseite"),
          BottomNavigationBarItem(icon: Icon(Icons.school), label: "Theorie"),
          BottomNavigationBarItem(
              icon: Icon(Icons.calendar_today), label: "Kalender"),
          BottomNavigationBarItem(
              icon: Icon(Icons.bar_chart), label: "Fortschritt"),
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
