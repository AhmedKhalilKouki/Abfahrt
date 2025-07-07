import 'package:flutter/material.dart';
import 'datenschutz_screen.dart'; // Import the new screen

class PrivacySecurityScreen extends StatelessWidget {
  const PrivacySecurityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Datenschutz & Sicherheit'), // Privacy & Security
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          ListTile(
            leading: const Icon(Icons.password),
            title: const Text('Passwort ändern'), // Change Password
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {
              // TODO: Implement change password functionality
            },
          ),
          ListTile(
            leading: const Icon(Icons.shield_outlined),
            title: const Text(
                'Zwei-Faktor-Authentifizierung'), // Two-Factor Authentication
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {
              // TODO: Implement 2FA setup
            },
          ),

          // ** NEW TILE ADDED HERE **
          ListTile(
            leading: const Icon(Icons.description_outlined),
            title: const Text('Datenschutzerklärung'), // Privacy Policy
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => const DatenschutzScreen()),
              );
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.delete_forever),
            title: const Text('Konto löschen'), // Delete Account
            textColor: Theme.of(context).colorScheme.primary,
            iconColor: Theme.of(context).colorScheme.primary,
            onTap: () {
              // TODO: Implement account deletion flow
            },
          ),
        ],
      ),
    );
  }
}
