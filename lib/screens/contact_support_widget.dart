import 'package:flutter/material.dart';

class ContactSupportWidget extends StatelessWidget {
  const ContactSupportWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Support kontaktieren'), // Contact Support
      content: const Text(
        'Wenn du Fragen oder Probleme hast, kontaktiere uns bitte unter:\n\n' // If you have questions or issues, please contact us at:
        '📧 support@abfahrt-app.com\n'
        '📞 +49 123 4567890',
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Schließen'), // Close
        ),
      ],
    );
  }
}
