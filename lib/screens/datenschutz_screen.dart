import 'package:flutter/material.dart';
import 'dashboard_screen.dart';

class DatenschutzScreen extends StatelessWidget {
  const DatenschutzScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Datenschutzerklärung'), // Privacy Policy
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
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Datenschutzerklärung für die Abfahrt App',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Text(
              'Stand: 06. Juli 2024', // Last Updated
              style: TextStyle(
                  fontStyle: FontStyle.italic,
                  color: Theme.of(context).colorScheme.primary),
            ),
            const SizedBox(height: 24),
            const Text(
              '1. Verantwortliche Stelle', // 1. Responsible Body
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Hier den Namen und die Kontaktdaten des Verantwortlichen einfügen.', // Insert the name and contact details of the responsible person here.
            ),
            const SizedBox(height: 24),
            const Text(
              '2. Erhobene Daten', // 2. Data Collected
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Wir erheben und verarbeiten folgende personenbezogene Daten von Ihnen: Vorname, Nachname, Geburtsdatum, Adresse, Telefonnummer, E-Mail-Adresse und die gewünschte Führerscheinklasse. Diese Daten werden zur Verwaltung Ihres Kontos und zur Organisation Ihres Fahrunterrichts verwendet.', // We collect and process the following personal data...
            ),
            const SizedBox(height: 24),
            const Text(
              '3. Zweck der Datenverarbeitung', // 3. Purpose of Data Processing
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Ihre Daten werden ausschließlich für die Bereitstellung der App-Funktionen, zur Kommunikation bezüglich Terminen und zur Abrechnung verwendet. Eine Weitergabe an Dritte findet nicht statt.', // Your data is used exclusively for...
            ),
            // ** WICHTIG: Fügen Sie hier Ihre vollständige und rechtlich geprüfte Datenschutzerklärung ein. **
            // ** IMPORTANT: Insert your complete and legally reviewed privacy policy here. **
          ],
        ),
      ),
    );
  }
}
