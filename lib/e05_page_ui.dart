import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'e06_page_ui.dart';
import 'workshop_widgets.dart';

class E05PageUI extends StatefulWidget {
  const E05PageUI({super.key});
  @override
  State<E05PageUI> createState() => _E05PageUIState();
}

class _E05PageUIState extends State<E05PageUI> {
  final digits = List.generate(4, (_) => TextEditingController());

  @override
  void dispose() {
    for (final digit in digits) {
      digit.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => WorkshopScreen(
    content: [
      const SizedBox(height: 12),
      const Row(
        children: [
          BackControl(),
          Expanded(
            child: Text(
              'OTP Verification',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
            ),
          ),
          SizedBox(width: 48),
        ],
      ),
      const SizedBox(height: 28),
      Image.asset('assets/img_orange3.png'),
      const SizedBox(height: 15),
      const Text(
        'Enter OTP',
        style: TextStyle(fontWeight: FontWeight.w800, fontSize: 22),
      ),
      const Text('A 4-digit code has been sent to your email.'),
      const SizedBox(height: 12),
      Align(
        alignment: Alignment.centerLeft,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 230),
          child: Row(
            children: [
              for (var index = 0; index < digits.length; index++)
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: Semantics(
                      label: 'OTP digit ${index + 1}',
                      child: TextField(
                        controller: digits[index],
                        keyboardType: TextInputType.number,
                        textAlign: TextAlign.center,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(1),
                        ],
                        onChanged: (value) {
                          if (value.isNotEmpty && index < digits.length - 1) {
                            FocusScope.of(context).nextFocus();
                          }
                          if (value.isEmpty && index > 0) {
                            FocusScope.of(context).previousFocus();
                          }
                        },
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: const Color(0xffeaeaea),
                          border: OutlineInputBorder(
                            borderSide: BorderSide.none,
                            borderRadius: BorderRadius.circular(9),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
      AccountLink(
        "Didn't receive the OTP?",
        'Resend',
        () => message(context, 'Workshop verification code: $demoCode'),
      ),
      ActionButton('Verify', () {
        if (digits.map((digit) => digit.text).join() == demoCode) {
          showPage(context, const E06PageUI());
        } else {
          message(context, 'Enter the 4-digit workshop code.');
        }
      }),
    ],
  );
}
