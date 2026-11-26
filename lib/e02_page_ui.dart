import 'package:flutter/material.dart';

import 'e03_page_ui.dart';
import 'e04_page_ui.dart';
import 'workshop_widgets.dart';

class E02PageUI extends StatefulWidget {
  const E02PageUI({super.key});
  @override
  State<E02PageUI> createState() => _E02PageUIState();
}

class _E02PageUIState extends State<E02PageUI> {
  final form = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) => Form(
    key: form,
    child: WorkshopScreen(
      header: 313,
      back: true,
      content: [
        const AccountTitle('Welcome back', 'Login to your account'),
        const AccountField(
          'Enter email or phone',
          keyboard: TextInputType.emailAddress,
        ),
        const AccountField('Password', password: true, reveal: true),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton(
            style: TextButton.styleFrom(foregroundColor: gold),
            onPressed: () => showPage(context, const E04PageUI()),
            child: const Text(
              'Forgot Password?',
              style: TextStyle(fontSize: 12),
            ),
          ),
        ),
        ActionButton('Log In', () {
          if (form.currentState!.validate()) {
            message(context, 'Login form completed.');
          }
        }),
        const SocialOptions(),
        AccountLink(
          "Don't have an Account?",
          'Create Account',
          () => showPage(context, const E03PageUI()),
        ),
      ],
    ),
  );
}
