import 'package:flutter/material.dart';
import 'dashboard_screen.dart';

class PasswordForgottenScreen extends StatelessWidget {
  const PasswordForgottenScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Passwort vergessen"), // Forgot Password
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
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Abfahrt",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const Text(
                  "Deine Reise zum neuen Führerschein beginnt hier!"), // Your journey...
              const SizedBox(height: 20),
              Row(
                children: [
                  Icon(Icons.drive_eta,
                      size: 40, color: Theme.of(context).colorScheme.primary),
                  const SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        "Setze dein Passwort zurück", // Reset Your Password
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(
                          "Bitte gib deine E-Mail-Adresse ein"), // Please enter your email address
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 20),
              const Text("E-Mail-Adresse"), // Email Address
              TextField(
                decoration: const InputDecoration(
                  labelText: "E-Mail-Adresse", // Email Address
                  hintText: "Gib deine E-Mail ein", // Enter your Email
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 5),
              const Text(
                  "Wir senden dir einen Link zum Zurücksetzen deines Passworts."), // We will send you a link...
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {},
                      child: const Text("Abbrechen"), // Cancel
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Theme.of(context).colorScheme.primary,
                      ),
                      child: const Text(
                          "Link zum Zurücksetzen senden"), // Send Reset Link
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 30),
              const Text(
                "Brauchst du Hilfe?", // Need Help?
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const Text("Häufige Probleme"), // Common Issues
              const SizedBox(height: 10),
              ListTile(
                leading: Icon(Icons.help,
                    color: Theme.of(context).colorScheme.primary),
                title: const Text(
                    "Ich habe keine E-Mail erhalten"), // I didn't receive an email
                subtitle: const Text(
                    "Überprüfe deinen Spam-Ordner"), // Check your spam folder
              ),
              ListTile(
                leading: Icon(Icons.person,
                    color: Theme.of(context).colorScheme.primary),
                title: const Text(
                    "Meine E-Mail-Adresse ist falsch"), // My email is incorrect
                subtitle:
                    const Text("Kontaktiere den Support"), // Contact support
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.vpn_key), label: "Anmelden"), // Login
          BottomNavigationBarItem(
              icon: Icon(Icons.phone), label: "Kontaktiere uns"), // Contact Us
        ],
      ),
    );
  }
}
