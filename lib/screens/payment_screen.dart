import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

import 'dashboard_screen.dart';
import 'calendar_screen.dart';
import 'quiz_screen.dart';
import 'settings_screen.dart';
import 'contact_support_widget.dart';
import 'help_widget.dart';

class Fee {
  final String id;
  final String title;
  final String category;
  final double amount;
  bool isPaid;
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

  final List<Fee> _allFees = [
    Fee(id: '1', title: 'Theory Lessons - Jan', category: 'Theory Lessons', amount: 300, isPaid: true, date: DateTime(2025, 1, 15)),
    Fee(id: '2', title: 'Driving Hours - Jan', category: 'Driving Hours', amount: 450, isPaid: true, date: DateTime(2025, 1, 25)),
    Fee(id: '3', title: 'Exam Fee - Feb', category: 'Exam Fee', amount: 150, isPaid: false, date: DateTime(2025, 2, 20)),
    Fee(id: '4', title: 'Driving Hours - Feb', category: 'Driving Hours', amount: 500, isPaid: false, date: DateTime(2025, 2, 28)),
    Fee(id: '5', title: 'Special Maneuvers', category: 'Driving Hours', amount: 120, isPaid: true, date: DateTime(2025, 3, 10)),
    Fee(id: '6', title: 'Highway Driving', category: 'Driving Hours', amount: 200, isPaid: false, date: DateTime(2025, 3, 18)),
    Fee(id: '7', title: 'Final Exam Fee', category: 'Exam Fee', amount: 150, isPaid: false, date: DateTime(2025, 4, 5)),
  ];

  List<Fee> _filteredFees = [];

  final List<String> _months = [
    'January', 'February', 'March', 'April', 'May', 'June',
    'July', 'August', 'September', 'October', 'November', 'December',
  ];
  final List<String> _categories = ['Theory Lessons', 'Driving Hours', 'Exam Fee'];

  @override
  void initState() {
    super.initState();
    _loadPaymentStatus();
  }

  Future<void> _loadPaymentStatus() async {
    final prefs = await SharedPreferences.getInstance();
    final paidIds = prefs.getStringList('paidFeeIds') ?? [];
    setState(() {
      for (var fee in _allFees) {
        fee.isPaid = paidIds.contains(fee.id);
      }
      _filteredFees = _allFees;
    });
  }

  Future<void> _savePaymentStatus() async {
    final prefs = await SharedPreferences.getInstance();
    final paidIds = _allFees.where((fee) => fee.isPaid).map((f) => f.id).toList();
    await prefs.setStringList('paidFeeIds', paidIds);
  }

  void _filterFees() {
    setState(() {
      _filteredFees = _allFees.where((fee) {
        final bool monthMatch = _selectedMonth == null || (fee.date.month - 1) == _months.indexOf(_selectedMonth!);
        final bool categoryMatch = _selectedCategory == null || fee.category == _selectedCategory;
        return monthMatch && categoryMatch;
      }).toList();
    });
  }

  double get _totalUnpaidBalance {
    return _filteredFees.where((fee) => !fee.isPaid).fold(0.0, (sum, item) => sum + item.amount);
  }

  void _handlePayment() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Choose Payment Method"),
        content: const Text("Do you want to pay your unpaid balance using a Credit Card?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                for (var fee in _filteredFees) {
                  if (!fee.isPaid) fee.isPaid = true;
                }
              });
              _savePaymentStatus();
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Successfully paid your fees via Credit Card.")),
              );
            },
            child: const Text("Pay Now"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Payment Tracking'),
        leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => Navigator.pop(context)),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SettingsScreen())),
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Row(
            children: [
              CircleAvatar(radius: 30, backgroundColor: Colors.grey, child: Icon(Icons.person, size: 40, color: Colors.white)),
              SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Driving School Student', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  Text('ID: 012345678', style: TextStyle(color: Colors.grey)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 24),
          DropdownButtonFormField<String>(
            value: _selectedMonth,
            hint: const Text('Filter by Month'),
            decoration: InputDecoration(border: OutlineInputBorder(borderRadius: BorderRadius.circular(8.0))),
            onChanged: (value) => setState(() {
              _selectedMonth = value;
              _filterFees();
            }),
            items: _months.map((month) => DropdownMenuItem(value: month, child: Text(month))).toList(),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            value: _selectedCategory,
            hint: const Text('Filter by Category'),
            decoration: InputDecoration(border: OutlineInputBorder(borderRadius: BorderRadius.circular(8.0))),
            onChanged: (value) => setState(() {
              _selectedCategory = value;
              _filterFees();
            }),
            items: _categories.map((cat) => DropdownMenuItem(value: cat, child: Text(cat))).toList(),
          ),
          const SizedBox(height: 24),
          const Text('Fees Overview', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          _filteredFees.isEmpty
              ? const Center(child: Text("No payments match the selected filters."))
              : ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _filteredFees.length,
            itemBuilder: (context, index) {
              final fee = _filteredFees[index];
              return _buildFeeItem(
                icon: _getIconForCategory(fee.category),
                title: fee.title,
                status: fee.isPaid ? 'Paid' : 'Unpaid',
                amount: '€${fee.amount.toStringAsFixed(2)}',
                statusColor: fee.isPaid ? Colors.green : Colors.red,
              );
            },
            separatorBuilder: (_, __) => const Divider(),
          ),
          const SizedBox(height: 24),
          const Text('Total Amount Due', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          Text('Total unpaid balance: €${_totalUnpaidBalance.toStringAsFixed(2)}', style: const TextStyle(color: Colors.grey)),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: _totalUnpaidBalance > 0 ? _handlePayment : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.black,
              foregroundColor: Colors.white,
              minimumSize: const Size(double.infinity, 50),
              disabledBackgroundColor: Colors.grey[600],
            ),
            child: const Text('Pay Now'),
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => showDialog(context: context, builder: (context) => const ContactSupportWidget()),
                  child: const Text('Contact Support'),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: ElevatedButton(
                  onPressed: () => showDialog(context: context, builder: (context) => const HelpWidget()),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Help'),
                ),
              ),
            ],
          ),
        ]),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 4,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          if (index == 4) return;
          final screens = [DashboardScreen(), QuizScreen(), CalendarScreen(), DashboardScreen()];
          Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => screens[index]));
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.menu_book), label: 'Theory'),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_today), label: 'Calendar'),
          BottomNavigationBarItem(icon: Icon(Icons.bar_chart), label: 'Progress'),
          BottomNavigationBarItem(icon: Icon(Icons.payment), label: 'Payments'),
        ],
      ),
    );
  }

  IconData _getIconForCategory(String category) {
    switch (category) {
      case 'Theory Lessons':
        return Icons.menu_book;
      case 'Driving Hours':
        return Icons.drive_eta;
      case 'Exam Fee':
        return Icons.grading;
      default:
        return Icons.receipt_long;
    }
  }

  Widget _buildFeeItem({
    required IconData icon,
    required String title,
    required String status,
    required String amount,
    required Color statusColor,
  }) {
    return ListTile(
      leading: Icon(icon, color: Theme.of(context).primaryColor),
      title: Text(title),
      subtitle: Text(status, style: TextStyle(color: statusColor, fontWeight: FontWeight.bold)),
      trailing: Text(amount, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
    );
  }
}
