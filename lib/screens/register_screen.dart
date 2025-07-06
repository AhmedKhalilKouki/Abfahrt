import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'login_screen.dart';
import 'user_repository.dart';
import 'dashboard_screen.dart';
import 'fee_repository.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController dobController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  String? _selectedLicenseClass;

  final List<String> licenseClasses = [
    'Klasse A (Motorrad)',
    'Klasse B (Auto)',
    'Klasse C (LKW)',
    'Klasse D (Bus)',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Registrieren"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Erstelle dein Konto',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                'Fülle die folgenden Felder aus, um loszulegen.',
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 32),
              const Text(
                "Vorname",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              TextField(
                controller: firstNameController,
                decoration: const InputDecoration(
                  hintText: 'Gib deinen Vornamen ein',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                "Nachname",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              TextField(
                controller: lastNameController,
                decoration: const InputDecoration(
                  hintText: 'Gib deinen Nachnamen ein',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                "Geburtsdatum",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              TextField(
                controller: dobController,
                decoration: const InputDecoration(
                  hintText: 'TT/MM/JJJJ',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.datetime,
              ),
              const SizedBox(height: 16),
              const Text(
                "Adresse",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              TextField(
                controller: addressController,
                decoration: const InputDecoration(
                  hintText: 'Gib deine Adresse ein',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                "Telefonnummer",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              TextField(
                controller: phoneController,
                decoration: const InputDecoration(
                  hintText: 'Gib deine Telefonnummer ein',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.phone,
              ),
              const SizedBox(height: 16),
              const Text(
                "Gewünschte Führerscheinklasse",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              DropdownButtonFormField<String>(
                value: _selectedLicenseClass,
                hint: const Text('Führerscheinklasse auswählen'),
                items: licenseClasses.map((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value),
                  );
                }).toList(),
                onChanged: (newValue) {
                  setState(() {
                    _selectedLicenseClass = newValue;
                  });
                },
                decoration: const InputDecoration(border: OutlineInputBorder()),
              ),
              const SizedBox(height: 16),
              const Text(
                "E-Mail",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              TextField(
                controller: emailController,
                decoration: const InputDecoration(
                  hintText: 'Gib deine E-Mail-Adresse ein',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                "Passwort",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              TextField(
                controller: passwordController,
                obscureText: true,
                decoration: const InputDecoration(
                  hintText: 'Gib dein Passwort ein',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () {
                    // Register the user
                    UserRepository.register(
                      email: emailController.text.trim(),
                      password: passwordController.text,
                      firstName: firstNameController.text.trim(),
                      lastName: lastNameController.text.trim(),
                      dob: dobController.text.trim(),
                      address: addressController.text.trim(),
                      phone: phoneController.text.trim(),
                      licenseClass: _selectedLicenseClass,
                    );

                    // Automatically add the registration fee
                    FeeRepository.addFee(
                      title:
                          'Grundbetrag - ${DateFormat('MMM yyyy', 'de_DE').format(DateTime.now())}',
                      category: 'Grundbetrag',
                      date: DateTime.now(),
                    );

                    // Navigate to the dashboard
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const DashboardScreen(),
                      ),
                      (Route<dynamic> route) => false,
                    );
                  },
                  child: const Text('Registrieren'),
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const LoginScreen(),
                      ),
                    );
                  },
                  child: const Text('Zum Anmelden wechseln'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
