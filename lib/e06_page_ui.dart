import 'package:flutter/material.dart';

import 'workshop_widgets.dart';

class E06PageUI extends StatefulWidget {
  const E06PageUI({super.key});
  @override
  State<E06PageUI> createState() => _E06PageUIState();
}

class _E06PageUIState extends State<E06PageUI> {
  final form = GlobalKey<FormState>();
  final password = TextEditingController();

  @override
  void dispose() {
    password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Form(
    key: form,
    child: WorkshopScreen(
      header: 313,
      back: true,
      content: [
        const FormHeading('Create New Password', 'Enter new password'),
        AccountField('New Password', password: true, controller: password),
        AccountField(
          'Confirm password',
          password: true,
          validator: (value) =>
              requiredField(value) ??
              (value == password.text ? null : 'Passwords do not match'),
        ),
        const SizedBox(height: 8),
        ActionButton('Submit', () {
          if (form.currentState!.validate()) {
            Navigator.popUntil(
              context,
              (route) => route.settings.name == '/login' || route.isFirst,
            );
            message(context, 'Password reset demo completed.');
          }
        }),
      ],
    ),
  );
}
