import 'package:flutter/material.dart';
import 'package:abfahrt/screens/user_repository.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = UserRepository.lastLoggedInUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Konto'),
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
          _buildDetailRow('Vorname', user?['firstName']), // First Name
          _buildDetailRow('Nachname', user?['lastName']), // Last Name
          _buildDetailRow('E-Mail', user?['email']), // Email
          _buildDetailRow('Geburtsdatum', user?['dob']), // Date of Birth
          _buildDetailRow('Adresse', user?['address']), // Address
          _buildDetailRow('Telefon', user?['phone']), // Phone
          _buildDetailRow(
              'Führerscheinklasse', user?['licenseClass']), // License Class
          const SizedBox(height: 30),
          ElevatedButton.icon(
            onPressed: () {
              // TODO: Implement edit functionality
            },
            icon: const Icon(Icons.edit),
            label: const Text('Daten bearbeiten'), // Edit Details
            style: ElevatedButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.primary,
              foregroundColor: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String title, String? value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title,
              style:
                  const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          Text(value ?? 'Nicht angegeben',
              style: const TextStyle(fontSize: 16)), // Not specified
        ],
      ),
    );
  }
}
