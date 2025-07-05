import 'package:flutter/material.dart';

class ContactSupportWidget extends StatelessWidget {
  const ContactSupportWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Contact Support'),
      content: const Text(
        'If you have questions or issues, please contact us at:\n\n'
            '📧 support@abfahrt-app.com\n'
            '📞 +49 123 4567890',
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
