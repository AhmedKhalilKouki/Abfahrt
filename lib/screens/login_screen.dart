import 'package:flutter/material.dart';
import 'register_screen.dart';
import 'dashboard_screen.dart';
import 'user_repository.dart';
import 'contact_support_widget.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late final TextEditingController emailController;
  late final TextEditingController passwordController;

  @override
  void initState() {
    super.initState();
    emailController = TextEditingController();
    passwordController = TextEditingController();
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              const Text(
                'Willkommen bei Abfahrt',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                'Deine Reise zum neuen Führerschein beginnt hier!',
                style: TextStyle(color: Theme.of(context).colorScheme.primary),
              ),
              const SizedBox(height: 32),
              Row(
                children: [
                  Image.asset(
                    'assets/images/logo_abfahrt.png',
                    height: 48,
                  ),
                  const SizedBox(width: 16),
                  const Expanded(
                    child: Text(
                      'Willkommen zurück!...\nWerde Teil unserer Lerngemeinschaft!',
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),
              const Text("E-Mail",
                  style: TextStyle(fontWeight: FontWeight.bold)),
              TextField(
                controller: emailController,
                autofocus: true,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(
                  hintText: 'Gib deine E-Mail-Adresse ein',
                  helperText: "Wir werden deine E-Mail niemals teilen.",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              const Text("Passwort",
                  style: TextStyle(fontWeight: FontWeight.bold)),
              TextField(
                controller: passwordController,
                obscureText: true,
                textInputAction: TextInputAction.done,
                decoration: const InputDecoration(
                  hintText: 'Gib dein Passwort ein',
                  helperText: "Mach es sicher!",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  const Spacer(),
                  OutlinedButton(
                    onPressed: () {
                      final email = emailController.text.trim();
                      final password = passwordController.text;
                      final success = UserRepository.login(email, password);
                      if (success) {
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const DashboardScreen()),
                              (Route<dynamic> route) => false,
                        );
                      } else {
                        showDialog(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: const Text("Anmeldung fehlgeschlagen"),
                            content: const Text(
                                "Ungültige E-Mail oder ungültiges Passwort."),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: const Text("OK"),
                              ),
                            ],
                          ),
                        );
                      }
                    },
                    child: const Text('Anmelden'),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              const Center(child: Text('Oder')),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.apple),
                      label: const Text('Apple-Konto'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.g_mobiledata_outlined),
                      label: const Text('Google-Konto'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const RegisterScreen()),
                    );
                  },
                  child: const Text('Zur Registrierung wechseln'),
                ),
              ),
              const SizedBox(height: 32),
              Center(
                child: TextButton.icon(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) => const ContactSupportWidget(),
                    );
                  },
                  icon: const Icon(Icons.phone),
                  label: const Text('Kontaktiere uns'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
