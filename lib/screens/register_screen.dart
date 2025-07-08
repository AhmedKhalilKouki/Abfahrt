import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'login_screen.dart';
import 'user_repository.dart';
import 'dashboard_screen.dart';
import 'fee_repository.dart';

class DateInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    if (newValue.text.length < oldValue.text.length) {
      return newValue;
    }

    var text = newValue.text.replaceAll(RegExp(r'[^0-9]'), '');
    var buffer = StringBuffer();

    for (int i = 0; i < text.length; i++) {
      if (i == 2 || i == 4) {
        buffer.write('/');
      }
      buffer.write(text[i]);
    }

    var newString = buffer.toString();
    return TextEditingValue(
      text: newString,
      selection: TextSelection.collapsed(offset: newString.length),
    );
  }
}

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();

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

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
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

      FeeRepository.addFee(
        title:
        'Grundbetrag - ${DateFormat('MMM yyyy', 'de_DE').format(DateTime.now())}',
        category: 'Grundbetrag',
        date: DateTime.now(),
      );

      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
          builder: (context) => const DashboardScreen(),
        ),
            (Route<dynamic> route) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Registrieren'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(builder: (context) => const DashboardScreen()),
                  (route) => false,
            );
          },
        ),
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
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
                TextFormField(
                  controller: firstNameController,
                  autofocus: true,
                  textInputAction: TextInputAction.next,
                  decoration: const InputDecoration(
                    labelText: 'Vorname',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) => (value ?? '').isEmpty
                      ? 'Bitte gib deinen Vornamen ein.'
                      : null,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: lastNameController,
                  textInputAction: TextInputAction.next,
                  decoration: const InputDecoration(
                    labelText: 'Nachname',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) => (value ?? '').isEmpty
                      ? 'Bitte gib deinen Nachnamen ein.'
                      : null,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: dobController,
                  textInputAction: TextInputAction.next,
                  decoration: const InputDecoration(
                    labelText: 'Geburtsdatum',
                    hintText: 'TT/MM/JJJJ',
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(8),
                    DateInputFormatter(),
                  ],
                  validator: (value) {
                    if ((value ?? '').isEmpty) {
                      return 'Bitte gib dein Geburtsdatum ein.';
                    }
                    if (!RegExp(r'^\d{2}\/\d{2}\/\d{4}$').hasMatch(value!)) {
                      return 'Bitte gib ein vollständiges Datum ein (TT/MM/JJJJ).';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: addressController,
                  textInputAction: TextInputAction.next,
                  decoration: const InputDecoration(
                    labelText: 'Adresse',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) => (value ?? '').isEmpty
                      ? 'Bitte gib deine Adresse ein.'
                      : null,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: phoneController,
                  textInputAction: TextInputAction.next,
                  decoration: const InputDecoration(
                    labelText: 'Telefonnummer',
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.phone,
                  validator: (value) {
                    if ((value ?? '').isEmpty) {
                      return 'Bitte gib deine Telefonnummer ein.';
                    }
                    if (!RegExp(r'^(?:\+49|0)[1-9][0-9]{1,}[0-9]{1,}$')
                        .hasMatch(value!)) {
                      return 'Bitte gib eine gültige Telefonnummer ein.';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  value: _selectedLicenseClass,
                  hint: const Text('Führerscheinklasse auswählen'),
                  decoration: const InputDecoration(
                      labelText: 'Führerscheinklasse',
                      border: OutlineInputBorder()),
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
                  validator: (value) =>
                  value == null ? 'Bitte wähle eine Klasse aus.' : null,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: emailController,
                  textInputAction: TextInputAction.next,
                  decoration: const InputDecoration(
                    labelText: 'E-Mail',
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    if ((value ?? '').isEmpty) {
                      return 'Bitte gib deine E-Mail-Adresse ein.';
                    }
                    if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value!)) {
                      return 'Bitte gib eine gültige E-Mail-Adresse ein.';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: passwordController,
                  obscureText: true,
                  textInputAction: TextInputAction.done,
                  decoration: const InputDecoration(
                    labelText: 'Passwort',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if ((value ?? '').isEmpty) {
                      return 'Bitte gib ein Passwort ein.';
                    }
                    if (value!.length < 6) {
                      return 'Das Passwort muss mindestens 6 Zeichen lang sein.';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: _submitForm,
                    style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        textStyle: const TextStyle(fontSize: 16)),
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
                    style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        textStyle: const TextStyle(fontSize: 16)),
                    child: const Text('Zum Anmelden wechseln'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
