import 'package:flutter/material.dart';

import 'e02_page_ui.dart';
import 'workshop_widgets.dart';

class E01PageUI extends StatelessWidget {
  const E01PageUI({super.key});
  @override
  Widget build(BuildContext context) => WorkshopScreen(
    content: [
      const SizedBox(height: 39),
      Image.asset('assets/img_orange1.png', fit: BoxFit.contain),
      const SizedBox(height: 7),
      const Text(
        'BERRY JUICE',
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 31, fontWeight: FontWeight.w900),
      ),
      const SizedBox(height: 16),
      const Text(
        'A lifesaver of healthy sip\nThe best vitamin for your health',
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
      ),
    ],
    footer: Padding(
      padding: const EdgeInsets.fromLTRB(8, 32, 8, 39),
      child: ActionButton(
        'Explore Now',
        () => showPage(context, const E02PageUI(), name: '/login'),
        arrow: true,
      ),
    ),
  );
}
