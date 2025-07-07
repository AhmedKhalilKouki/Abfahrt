import 'dart:io';
import 'package:flutter/material.dart';
import 'package:pie_chart/pie_chart.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:abfahrt/screens/user_repository.dart';
import 'package:abfahrt/screens/fee_repository.dart'; // ** IMPORT THE NEW REPOSITORY **

import 'dashboard_screen.dart';
import 'calendar_screen.dart';
import 'quiz_screen.dart';
import 'settings_screen.dart';
import 'contact_support_widget.dart';
import 'help_widget.dart';
import 'progress_screen.dart';

// The Fee class can now be defined in fee_repository.dart if you wish,
// but keeping it here also works as long as it's imported correctly.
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
  File? _profileImage;
  String? _selectedMonth;
  String? _selectedCategory;

  // ** GET FEES FROM THE REPOSITORY **
  late List<Fee> _allFees;
  List<Fee> _filteredFees = [];

  final List<String> _months = [
    'Januar',
    'Februar',
    'März',
    'April',
    'Mai',
    'Juni',
    'Juli',
    'August',
    'September',
    'Oktober',
    'November',
    'Dezember'
  ];
  final List<String> _categories = [
    'Theoriestunden',
    'Fahrstunden',
    'Prüfungsgebühr',
    'Theorieprüfung',
    'Sonderfahrten',
    'Simulatorstunden',
  ];

  @override
  void initState() {
    super.initState();
    _allFees =
        FeeRepository.getAllFees(); // Load fees from the central repository
    _loadPaymentStatus();
    _loadProfileImage();
  }

  Future<void> _loadProfileImage() async {
    final imagePath = UserRepository.lastLoggedInUser?['profileImagePath'];
    if (imagePath != null && imagePath.isNotEmpty) {
      setState(() {
        _profileImage = File(imagePath);
      });
    }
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
    final paidIds =
        _allFees.where((fee) => fee.isPaid).map((f) => f.id).toList();
    await prefs.setStringList('paidFeeIds', paidIds);
  }

  void _filterFees() {
    setState(() {
      _filteredFees = _allFees.where((fee) {
        final bool monthMatch = _selectedMonth == null ||
            (_months.indexOf(_selectedMonth!) == fee.date.month - 1);
        final bool categoryMatch =
            _selectedCategory == null || fee.category == _selectedCategory;
        return monthMatch && categoryMatch;
      }).toList();
    });
  }

  double get _totalPaidBalance {
    return _allFees
        .where((fee) => fee.isPaid)
        .fold(0.0, (sum, item) => sum + item.amount);
  }

  double get _totalUnpaidBalance {
    return _allFees
        .where((fee) => !fee.isPaid)
        .fold(0.0, (sum, item) => sum + item.amount);
  }

  void _handlePayment(Fee fee) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Zahlung bestätigen"),
        content: Text(
          "Möchten Sie '${fee.title}' in Höhe von €${fee.amount.toStringAsFixed(2)} bezahlen?",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Abbrechen"),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                fee.isPaid = true;
              });
              _savePaymentStatus();
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                    content: Text("'${fee.title}' wurde erfolgreich bezahlt.")),
              );
            },
            child: const Text("Jetzt bezahlen"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Refresh the list every time the screen builds to catch new appointments
    _allFees = FeeRepository.getAllFees();

    final user = UserRepository.lastLoggedInUser;
    final String userName = user != null
        ? '${user['firstName']} ${user['lastName']}'
        : 'Fahrschüler';

    final Map<String, double> dataMap = {
      "Offener Betrag": _totalUnpaidBalance,
      "Bereits bezahlt": _totalPaidBalance,
    };

    return Scaffold(
      appBar: AppBar(
        title: const Text('Zahlungen'),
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
            icon: const Icon(Icons.settings),
            onPressed: () => Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const SettingsScreen()))
                .then((_) {
              _loadProfileImage();
            }),
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(
            children: [
              CircleAvatar(
                radius: 30,
                backgroundColor: Colors.grey.shade300,
                backgroundImage:
                    _profileImage != null ? FileImage(_profileImage!) : null,
                child: _profileImage == null
                    ? const Icon(Icons.person, size: 40, color: Colors.white)
                    : null,
              ),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(userName,
                      style: const TextStyle(
                          fontSize: 18, fontWeight: FontWeight.bold)),
                  const Text('ID: 012345678',
                      style: TextStyle(color: Colors.grey)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 24),
          const Text('Finanzübersicht',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(8),
            ),
            height: 180,
            child: PieChart(
              dataMap: dataMap,
              chartRadius: MediaQuery.of(context).size.width / 4,
              chartType: ChartType.ring,
              colorList: const [Colors.redAccent, Colors.green],
              chartValuesOptions: const ChartValuesOptions(
                showChartValuesInPercentage: false,
                showChartValueBackground: false,
                showChartValues: true,
                decimalPlaces: 2,
                chartValueStyle: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              legendOptions: const LegendOptions(
                legendPosition: LegendPosition.bottom,
                showLegendsInRow: true,
              ),
            ),
          ),
          const SizedBox(height: 24),
          DropdownButtonFormField<String>(
            value: _selectedMonth,
            hint: const Text('Nach Monat filtern'),
            decoration: InputDecoration(
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.0))),
            onChanged: (value) => setState(() {
              _selectedMonth = value;
              _filterFees();
            }),
            items: _months
                .map((month) =>
                    DropdownMenuItem(value: month, child: Text(month)))
                .toList(),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            value: _selectedCategory,
            hint: const Text('Nach Kategorie filtern'),
            decoration: InputDecoration(
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.0))),
            onChanged: (value) => setState(() {
              _selectedCategory = value;
              _filterFees();
            }),
            items: _categories
                .map((cat) => DropdownMenuItem(value: cat, child: Text(cat)))
                .toList(),
          ),
          const SizedBox(height: 24),
          const Text('Gebührenübersicht',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          _filteredFees.isEmpty
              ? const Center(
                  child: Text(
                      "Keine Zahlungen entsprechen den gewählten Filtern."))
              : ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: _filteredFees.length,
                  itemBuilder: (context, index) {
                    final fee = _filteredFees[index];
                    return _buildFeeItem(fee);
                  },
                  separatorBuilder: (_, __) => const Divider(),
                ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => showDialog(
                      context: context,
                      builder: (context) => const ContactSupportWidget()),
                  child: const Text('Support kontaktieren'),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: ElevatedButton(
                  onPressed: () => showDialog(
                      context: context,
                      builder: (context) => const HelpWidget()),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).colorScheme.primary,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Hilfe'),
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
          final screens = [
            DashboardScreen(),
            QuizScreen(),
            CalendarScreen(),
            ProgressScreen()
          ];
          Navigator.pushReplacement(
              context, MaterialPageRoute(builder: (_) => screens[index]));
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Startseite'),
          BottomNavigationBarItem(
              icon: Icon(Icons.menu_book), label: 'Theorie'),
          BottomNavigationBarItem(
              icon: Icon(Icons.calendar_today), label: 'Kalender'),
          BottomNavigationBarItem(
              icon: Icon(Icons.bar_chart), label: 'Fortschritt'),
          BottomNavigationBarItem(
              icon: Icon(Icons.payment), label: 'Zahlungen'),
        ],
      ),
    );
  }

  IconData _getIconForCategory(String category) {
    switch (category) {
      case 'Theoriestunden':
        return Icons.menu_book;
      case 'Fahrstunden':
        return Icons.drive_eta;
      case 'Sonderfahrten':
        return Icons.directions_car;
      case 'Simulatorstunden':
        return Icons.computer;
      case 'Theorieprüfung':
        return Icons.quiz;
      case 'Fahrprüfung':
        return Icons.check_circle;
      case 'Prüfungsgebühr':
        return Icons.grading;
      default:
        return Icons.receipt_long;
    }
  }

  Widget _buildFeeItem(Fee fee) {
    return ListTile(
      leading: Icon(_getIconForCategory(fee.category),
          color: Theme.of(context).primaryColor),
      title: Text(fee.title),
      subtitle: Text(
        fee.isPaid ? 'Bezahlt' : 'Unbezahlt',
        style: TextStyle(
          color: fee.isPaid ? Colors.green : Colors.red,
          fontWeight: FontWeight.bold,
        ),
      ),
      trailing: fee.isPaid
          ? Text(
              '€${fee.amount.toStringAsFixed(2)}',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.grey,
                decoration: TextDecoration.lineThrough,
              ),
            )
          : ElevatedButton(
              onPressed: () => _handlePayment(fee),
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 12),
              ),
              child: Text('Bezahlen: €${fee.amount.toStringAsFixed(2)}'),
            ),
    );
  }
}
