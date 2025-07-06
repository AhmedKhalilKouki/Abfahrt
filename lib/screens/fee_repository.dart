import 'package:abfahrt/screens/payment_screen.dart';

class FeeRepository {
  // The list now starts empty. Fees are added upon user action.
  static final List<Fee> _allFees = [];

  // ** PRICES UPDATED FROM FAHR-PRAXIS.DE FOR KLASSE B **
  static const Map<String, double> standardPrices = {
    'Grundbetrag': 600.00, // Basic registration fee
    'Fahrstunde': 75.00, // Standard driving lesson
    'Sonderfahrt': 90.00, // Special driving lesson (e.g., highway)
    'Theorieprüfung': 150.00, // Theoretical Exam
    'Fahrprüfung': 259.00, // Practical Exam
    'Simulatorstunde': 35.00, // Simulator lesson
  };

  static List<Fee> getAllFees() {
    return _allFees;
  }

  static void addFee({
    required String title,
    required String category,
    required DateTime date,
  }) {
    final double amount = standardPrices[category] ?? 0.0;
    final newFee = Fee(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      category: category,
      amount: amount,
      isPaid: false,
      date: date,
    );
    _allFees.add(newFee);
  }
}
