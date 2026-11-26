import 'package:flutter/material.dart';

import 'workshop_widgets.dart';

class E03PageUI extends StatefulWidget {
  const E03PageUI({super.key});
  @override
  State<E03PageUI> createState() => _E03PageUIState();
}

class _E03PageUIState extends State<E03PageUI> {
  final form = GlobalKey<FormState>();

  void showPolicy(String title) => showDialog<void>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(title),
      content: const Text(
        'Orange ส้ม is a UI workshop demo. Form entries stay in the app session.',
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Close'),
        ),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) => Form(
    key: form,
    child: WorkshopScreen(
      header: 200,
      content: [
        const AccountTitle('Register', 'Create your new account'),
        const AccountField('Name'),
        const AccountField(
          'E-mail',
          keyboard: TextInputType.emailAddress,
          validator: emailField,
        ),
        const AccountField('Phone', keyboard: TextInputType.phone),
        const AccountField('Password', password: true),
        const Text(
          'By signing up, you agree to our',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 12),
        ),
        Wrap(
          alignment: WrapAlignment.center,
          children: [
            for (final title in ['Terms & Conditions', 'Privacy Policy'])
              TextButton(
                onPressed: () => showPolicy(title),
                style: TextButton.styleFrom(
                  foregroundColor: gold,
                  textStyle: const TextStyle(fontSize: 12),
                ),
                child: Text(title),
              ),
          ],
        ),
        ActionButton('Sign Up', () {
          if (form.currentState!.validate()) {
            Navigator.pop(context);
            message(context, 'Registration form completed.');
          }
        }),
        const SocialOptions(),
        AccountLink(
          'Already have an Account?',
          'Log in',
          () => Navigator.pop(context),
        ),
      ],
    ),
  );
}
