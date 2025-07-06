import 'package:flutter/material.dart';

class HelpWidget extends StatelessWidget {
  const HelpWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Hilfe & FAQs'), // Help & FAQs
      content: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
                "❓ Wie kann ich meine Zahlungen verfolgen?"), // How can I track my payments?
            Text(
                "→ Gehe zu 'Zahlungen' und überprüfe die Liste der Gebühren."), // Go to 'Payments' and check the list of fees.
            SizedBox(height: 12),
            Text(
                "❓ Wie kontaktiere ich den Support?"), // How do I contact support?
            Text(
                "→ Benutze den 'Support kontaktieren'-Button."), // Use the 'Contact Support' button.
            SizedBox(height: 12),
            Text(
                "❓ Was ist, wenn ich eine Fahrstunde verpasse?"), // What if I miss a lesson?
            Text(
                "→ Bitte benachrichtige deinen Fahrlehrer per E-Mail."), // Please notify your instructor via email.
          ],
        ),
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
