import 'package:flutter/material.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard')),
      body: GridView.count(
        crossAxisCount: 2,
        padding: const EdgeInsets.all(16.0),
        crossAxisSpacing: 16.0,
        mainAxisSpacing: 16.0,
        children: [
          _buildDashboardCard(context, Icons.quiz, 'Driving Quiz'),
          _buildDashboardCard(context, Icons.book_online, 'Book Lesson'),
          _buildDashboardCard(context, Icons.calendar_today, 'Calendar'),
          _buildDashboardCard(context, Icons.payment, 'Payments'),
          _buildDashboardCard(context, Icons.schedule, 'Appointments'),
          _buildDashboardCard(context, Icons.settings, 'Settings'),
        ],
      ),
    );
  }

  Widget _buildDashboardCard(
    BuildContext context,
    IconData icon,
    String title,
  ) {
    return GestureDetector(
      onTap: () {
        // Add screen-specific navigation here
      },
      child: Card(
        elevation: 4.0,
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 48.0),
              const SizedBox(height: 8.0),
              Text(title),
            ],
          ),
        ),
      ),
    );
  }
}
