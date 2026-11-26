import 'package:flutter/material.dart';

import 'e01_page_ui.dart';

void main() => runApp(const OrangeApp());

class OrangeApp extends StatelessWidget {
  const OrangeApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Orange ส้ม',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      scaffoldBackgroundColor: Colors.white,
      colorSchemeSeed: const Color(0xffff9410),
    ),
    home: const E01PageUI(),
  );
}
