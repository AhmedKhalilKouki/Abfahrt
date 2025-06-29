import 'package:flutter/material.dart';
import'package:pie_chart/pie_chart.dart';
import 'calendar_screen.dart';
import 'quiz_screen.dart';



final Map<String, double> dataMap = {
  "Correct": 65,
  "Incorrect": 25,
  "Unanswered": 10,
};
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Welcome to Abfahrt"),
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Progress Overview", style: TextStyle(fontWeight: FontWeight.bold)),
            const Text("Stay on track!"),
            const SizedBox(height: 12),

            Row(
              children: [
                _buildProgressCard("Theory Completed", "75%", "+5%"),
                _buildProgressCard("Driving Lessons", "10/20", "+1"),
                _buildProgressCard("Streak", "3 Days", ""),
              ],
            ),

            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () {},
                child: const Text("View Details ➤"),
              ),
            ),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const QuizScreen()),
                );
              },
              child: const Text("Start Theory Quiz"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.black,
                side: const BorderSide(color: Colors.black),
                minimumSize: const Size.fromHeight(48),
              ),
            ),
            const SizedBox(height: 8),


            ElevatedButton(
              onPressed: () {},
              child: const Text("Book Lesson"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.black,
                side: const BorderSide(color: Colors.black),
                minimumSize: const Size.fromHeight(48),
              ),
            ),

            const SizedBox(height: 8),

            ElevatedButton(
              onPressed: () {},
              child: const Text("View Progress"),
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
                  MaterialPageRoute(builder: (context) => const CalendarScreen()),
                );
              },
              child: const Text("View Calendar"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.black,
                side: const BorderSide(color: Colors.black),
                minimumSize: const Size.fromHeight(48),
              ),
            ),

            const SizedBox(height: 24),

            const Text("Theory Learning Progress", style: TextStyle(fontWeight: FontWeight.bold)),
            const Text("Completed"),
            const SizedBox(height: 8),

            Container(
              height: 160,
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(8),
              ),
              child:PieChart(
                dataMap: dataMap,
                chartRadius:120,
                chartType:ChartType.disc,
                chartValuesOptions:const ChartValuesOptions(
                  showChartValues:true,
                  showChartValuesInPercentage: true,
                  showChartValueBackground:false,

                )
              )
            ),

            const SizedBox(height: 24),

            const Text("Tip of the Day", style: TextStyle(fontWeight: FontWeight.bold)),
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
                  Text("Stay Focused!", style: TextStyle(fontWeight: FontWeight.bold)),
                  SizedBox(height: 4),
                  Text("Take breaks while preparing for your theory exam"),
                ],
              ),
            ),

            // Abstand zur BottomNavigationBar
            const SizedBox(height: kBottomNavigationBarHeight + 24),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.red, // oder testweise Colors.red
        currentIndex: 2,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.school), label: "Theory"),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_today), label: "Calendar"),
          BottomNavigationBarItem(icon: Icon(Icons.show_chart), label: "Progress"),
          BottomNavigationBarItem(icon: Icon(Icons.payment), label: "Payments"),
        ],
      ),
    );
  }
}

// Widget außerhalb der Klasse belassen
Widget _buildProgressCard(String title, String value, String change) {
  return Expanded(
    child: Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 12)),
          const SizedBox(height: 4),
          Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          if (change.isNotEmpty)
            Text(change, style: const TextStyle(color: Colors.green)),
        ],
      ),
    ),
  );
}
