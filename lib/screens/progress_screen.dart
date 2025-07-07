import 'package:abfahrt/screens/quiz_screen.dart';
import 'package:flutter/material.dart';
import 'package:pie_chart/pie_chart.dart';

// Import other screens for navigation
import 'dashboard_screen.dart';
import 'calendar_screen.dart';
import 'payment_screen.dart';

class ProgressScreen extends StatelessWidget {
  ProgressScreen({super.key});

  // Data for the pie chart in German
  final Map<String, double> dataMap = {
    "Abgeschlossen": 15, // Completed
    "Verbleibend": 5 // Remaining
  };

  final List<Color> colorList = const [
    Colors.green,
    Color.fromARGB(255, 224, 224, 224),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Fortschritt'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(builder: (context) => const DashboardScreen()),
              (route) => false,
            );
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.bar_chart),
            onPressed: () {
              // Potentially show a more detailed statistics page
            },
          ),
          IconButton(
            icon: const Icon(Icons.calendar_today),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const CalendarScreen()),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Learning Streak Section
            _buildStreakCard(context),
            const SizedBox(height: 24),

            // Completed vs Remaining Topics Chart
            const Text(
              'Abgeschlossene vs. verbleibende Themen', // Completed vs Remaining Topics
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text('Anzahl', style: TextStyle(color: Colors.grey)), // Count
            const SizedBox(height: 16),
            PieChart(
              dataMap: dataMap,
              animationDuration: const Duration(milliseconds: 800),
              chartLegendSpacing: 42,
              chartRadius: MediaQuery.of(context).size.width / 3.5,
              colorList: colorList,
              initialAngleInDegree: -90,
              chartType: ChartType.ring,
              ringStrokeWidth: 28,
              centerText: "Themen", // Topics
              legendOptions: const LegendOptions(
                showLegends: false,
              ),
              chartValuesOptions: const ChartValuesOptions(
                showChartValues: false,
              ),
            ),
            const SizedBox(height: 24),

            // Weak Areas Section
            const Text(
              'Schwachstellen', // Weak Areas
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const Text('Zu wiederholende Themen'), // Topics to Review
            const SizedBox(height: 16),
            _buildWeakAreaItem(
              context,
              icon: Icons.traffic,
              iconColor: Colors.amber,
              title: 'Verkehrszeichen', // Traffic Signs
              subtitle: 'Schwachstelle', // Weak Area
              status: 'Verbesserung erforderlich!', // Improvement Needed!
              statusColor: Colors.orange,
            ),
            _buildWeakAreaItem(
              context,
              icon: Icons.rule,
              iconColor: Colors.red,
              title: 'Regeln', // Rules
              subtitle: 'Schwachstelle', // Weak Area
              status: 'Benötigt Aufmerksamkeit!', // Needs Attention!
              statusColor: Colors.red,
            ),
            _buildWeakAreaItem(
              context,
              icon: Icons.shield,
              iconColor: Colors.green,
              title: 'Sicheres Fahren', // Safe Driving
              subtitle: 'Stärkenbereich', // Strong Area
              status: 'Gut gemacht!', // Well Done!
              statusColor: Colors.green,
            ),
            const SizedBox(height: 24),

            // Action Buttons
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  // TODO: Implement "Start Review" functionality
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  foregroundColor: Colors.white,
                  side:
                      BorderSide(color: Theme.of(context).colorScheme.primary),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text('Wiederholung starten'), // Start Review
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  // TODO: Implement "Review Problem Topics" functionality
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                    'Problemthemen wiederholen'), // Review Problem Topics
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: 3,
        selectedItemColor: Theme.of(context).primaryColor,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          if (index == 3) return;

          switch (index) {
            case 0:
              Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const DashboardScreen()));
              break;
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
            case 4:
              Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const PaymentScreen()));
              break;
          }
        },
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.home), label: "Startseite"), // Home
          BottomNavigationBarItem(
              icon: Icon(Icons.school), label: "Theorie"), // Theory
          BottomNavigationBarItem(
              icon: Icon(Icons.calendar_today), label: "Kalender"), // Calendar
          BottomNavigationBarItem(
              icon: Icon(Icons.bar_chart), label: "Fortschritt"), // Progress
          BottomNavigationBarItem(
              icon: Icon(Icons.payment), label: "Zahlungen"), // Payments
        ],
      ),
    );
  }

  Widget _buildStreakCard(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Lernsträhne', // Learning Streak
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                OutlinedButton(
                  onPressed: () {},
                  child: const Text('Strähne ansehen >'), // Review Streak >
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Colors.grey),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ],
            ),
            const Text(
              '3-Tage-Lernsträhne', // 3-day learning streak
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                _buildProgressIndicator(
                    'Abgeschlossene Themen', '15'), // Completed Topics
                const SizedBox(width: 16),
                _buildProgressIndicator('Verbleibende Themen', '5',
                    change: '-2'), // Remaining Topics
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProgressIndicator(String title, String value, {String? change}) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.grey[100],
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(color: Colors.grey, fontSize: 12),
            ),
            const SizedBox(height: 4),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                if (change != null)
                  Padding(
                    padding: const EdgeInsets.only(left: 8.0, bottom: 2.0),
                    child: Text(
                      change,
                      style: const TextStyle(color: Colors.red, fontSize: 14),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWeakAreaItem(
    BuildContext context, {
    required IconData icon,
    required Color iconColor,
    required String title,
    required String subtitle,
    required String status,
    required Color statusColor,
  }) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        side: BorderSide(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: iconColor.withOpacity(0.1),
          child: Icon(icon, color: iconColor),
        ),
        title: Text(title),
        subtitle: Text(subtitle, style: const TextStyle(color: Colors.grey)),
        trailing: Text(
          status,
          style: TextStyle(color: statusColor, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
