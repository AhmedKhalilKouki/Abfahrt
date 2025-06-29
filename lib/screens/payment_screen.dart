import 'package:flutter/material.dart';
import 'dart:math';

// Import all the necessary screens for navigation
import 'settings_screen.dart';
import 'calendar_screen.dart';
import 'dashboard_screen.dart';
//import 'theory_screen.dart';
//import 'progress_screen.dart';

// Data model for a fee item
class Fee {
  final String id;
  final String title;
  final String category;
  final double amount;
  final bool isPaid;
  final DateTime date;

  Fee({
    required this.id,
    required this.title,
    required this.category,
    required this.amount,
    required this.isPaid,
    required this.date,
  });
}

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  String? _selectedMonth;
  String? _selectedCategory;

  // Full list of mock fee data
  final List<Fee> _allFees = [
    Fee(
      id: '1',
      title: 'Theory Lessons - Jan',
      category: 'Theory Lessons',
      amount: 300,
      isPaid: true,
      date: DateTime(2025, 1, 15),
    ),
    Fee(
      id: '2',
      title: 'Driving Hours - Jan',
      category: 'Driving Hours',
      amount: 450,
      isPaid: true,
      date: DateTime(2025, 1, 25),
    ),
    Fee(
      id: '3',
      title: 'Exam Fee - Feb',
      category: 'Exam Fee',
      amount: 150,
      isPaid: false,
      date: DateTime(2025, 2, 20),
    ),
    Fee(
      id: '4',
      title: 'Driving Hours - Feb',
      category: 'Driving Hours',
      amount: 500,
      isPaid: false,
      date: DateTime(2025, 2, 28),
    ),
    Fee(
      id: '5',
      title: 'Special Maneuvers',
      category: 'Driving Hours',
      amount: 120,
      isPaid: true,
      date: DateTime(2025, 3, 10),
    ),
    Fee(
      id: '6',
      title: 'Highway Driving',
      category: 'Driving Hours',
      amount: 200,
      isPaid: false,
      date: DateTime(2025, 3, 18),
    ),
    Fee(
      id: '7',
      title: 'Final Exam Fee',
      category: 'Exam Fee',
      amount: 150,
      isPaid: false,
      date: DateTime(2025, 4, 5),
    ),
  ];

  // The list of fees that will be displayed in the UI
  List<Fee> _filteredFees = [];

  final List<String> _months = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];
  final List<String> _categories = [
    'Theory Lessons',
    'Driving Hours',
    'Exam Fee',
  ];

  @override
  void initState() {
    super.initState();
    // Initially, show all fees
    _filteredFees = _allFees;
  }

  // Logic to filter the fees based on the selected month and category
  void _filterFees() {
    setState(() {
      _filteredFees = _allFees.where((fee) {
        final bool monthMatch =
            _selectedMonth == null ||
            (fee.date.month - 1) == _months.indexOf(_selectedMonth!);
        final bool categoryMatch =
            _selectedCategory == null || fee.category == _selectedCategory;
        return monthMatch && categoryMatch;
      }).toList();
    });
  }

  // Calculate the total unpaid balance from the currently filtered list
  double get _totalUnpaidBalance {
    return _filteredFees
        .where((fee) => !fee.isPaid)
        .fold(0.0, (sum, item) => sum + item.amount);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('Payment Tracking'),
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
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // User Info
            const Row(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.grey,
                  child: Icon(Icons.person, size: 40, color: Colors.white),
                ),
                SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'John Doe',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Driving School Student',
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Filter Dropdowns
            DropdownButtonFormField<String>(
              value: _selectedMonth,
              hint: const Text('Filter by Month'),
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 16.0),
              ),
              onChanged: (String? newValue) {
                setState(() {
                  _selectedMonth = newValue;
                  _filterFees();
                });
              },
              items: _months.map<DropdownMenuItem<String>>((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: _selectedCategory,
              hint: const Text('Filter by Category'),
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 16.0),
              ),
              onChanged: (String? newValue) {
                setState(() {
                  _selectedCategory = newValue;
                  _filterFees();
                });
              },
              items: _categories.map<DropdownMenuItem<String>>((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
            ),
            const SizedBox(height: 24),

            // Fees Overview
            const Text(
              'Fees Overview',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            _filteredFees.isEmpty
                ? const Center(
                    child: Text("No payments match the selected filters."),
                  )
                : ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _filteredFees.length,
                    itemBuilder: (context, index) {
                      final fee = _filteredFees[index];
                      return _buildFeeItem(
                        context,
                        icon: _getIconForCategory(fee.category),
                        title: fee.title,
                        status: fee.isPaid ? 'Paid' : 'Unpaid',
                        amount: '\€${fee.amount.toStringAsFixed(2)}',
                        statusColor: fee.isPaid ? Colors.green : Colors.red,
                      );
                    },
                    separatorBuilder: (context, index) => const Divider(),
                  ),
            const SizedBox(height: 24),

            // Total Amount Due
            const Text(
              'Total Amount Due',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            Text(
              'Total unpaid balance: \€${_totalUnpaidBalance.toStringAsFixed(2)}',
              style: const TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 24),

            // Pay Now Button
            ElevatedButton(
              onPressed: _totalUnpaidBalance > 0
                  ? () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            'Redirecting to payment gateway for \€${_totalUnpaidBalance.toStringAsFixed(2)}...',
                          ),
                        ),
                      );
                    }
                  : null, // Disable button if nothing is due
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 50),
                disabledBackgroundColor: Colors.grey[700],
              ),
              child: const Text('Pay Now'),
            ),
            const SizedBox(height: 24),

            // Support Buttons
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Opening support chat...'),
                        ),
                      );
                    },
                    child: const Text('Contact Support'),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Opening help articles...'),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('Help'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: 4,
        selectedItemColor: Theme.of(context).primaryColor,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          if (index == 4) return; // Do nothing if already on this screen

          switch (index) {
            case 0:
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => const DashboardScreen(),
                ),
              );
              break;
            case 1:
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => const DashboardScreen(),
                ),
              );
              break;
            case 2:
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const CalendarScreen()),
              );
              break;
            case 3:
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => const DashboardScreen(),
                ),
              );
              break;
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.menu_book), label: 'Theory'),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_today),
            label: 'Calendar',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart),
            label: 'Progress',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.payment), label: 'Payments'),
        ],
      ),
    );
  }

  IconData _getIconForCategory(String category) {
    switch (category) {
      case 'Theorieunterricht':
        return Icons.menu_book;
      case 'Fahrstunden':
        return Icons.drive_eta;
      case 'Exam Fee':
        return Icons.grading;
      default:
        return Icons.receipt_long;
    }
  }

  Widget _buildFeeItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String status,
    required String amount,
    required Color statusColor,
  }) {
    return ListTile(
      leading: Icon(icon, color: Theme.of(context).primaryColor),
      title: Text(title),
      subtitle: Text(
        status,
        style: TextStyle(color: statusColor, fontWeight: FontWeight.bold),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            amount,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(width: 8),
          const Icon(Icons.info_outline, color: Colors.grey),
        ],
      ),
    );
  }
}
