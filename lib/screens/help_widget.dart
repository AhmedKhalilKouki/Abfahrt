import 'package:flutter/material.dart';

class HelpWidget extends StatelessWidget {
  const HelpWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Help & FAQs'),
      content: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text("❓ How can I track my payments?"),
            Text("→ Go to 'Payments' and check the list of fees."),
            SizedBox(height: 12),
            Text("❓ How do I contact support?"),
            Text("→ Use the 'Contact Support' button."),
            SizedBox(height: 12),
            Text("❓ What if I miss a lesson?"),
            Text("→ Please notify your instructor via email."),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Close'),
        ),
      ],
    );
  }
}
