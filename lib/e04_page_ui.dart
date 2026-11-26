import 'package:flutter/material.dart';

import 'e05_page_ui.dart';
import 'workshop_widgets.dart';

class E04PageUI extends StatefulWidget {
  const E04PageUI({super.key});
  @override
  State<E04PageUI> createState() => _E04PageUIState();
}

class _E04PageUIState extends State<E04PageUI> {
  final form = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) => Form(
    key: form,
    child: WorkshopScreen(
      header: 313,
      back: true,
      content: [
        const FormHeading('Forgot your password?', 'Enter email address'),
        const AccountField(
          'Email address',
          keyboard: TextInputType.emailAddress,
          validator: emailField,
        ),
        const SizedBox(height: 8),
        ActionButton('Send code', () {
          if (form.currentState!.validate()) {
            showPage(context, const E05PageUI());
            message(context, 'Workshop verification code: $demoCode');
          }
        }),
      ],
      footer: AccountLink(
        'Remember your password?',
        'Back to login',
        () => Navigator.pop(context),
      ),
    ),
  );
}
