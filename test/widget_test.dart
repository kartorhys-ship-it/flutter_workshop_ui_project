import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_workshop_ui_project/main.dart';

void main() {
  Future<void> start(WidgetTester tester) async {
    await tester.binding.setSurfaceSize(const Size(430, 932));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(const OrangeApp());
    await tester.pumpAndSettle();
    expect(find.text('BERRY JUICE'), findsOneWidget);
    await tester.tap(find.text('Explore Now'));
    await tester.pumpAndSettle();
    expect(find.text('Welcome back'), findsOneWidget);
  }

  testWidgets('Welcome, login, and registration at iPhone 15 Pro Max size', (
    tester,
  ) async {
    await start(tester);
    await tester.tap(find.byTooltip('Show password'));
    await tester.pumpAndSettle();
    expect(find.byTooltip('Hide password'), findsOneWidget);
    final create = find.text('Create Account');
    await tester.ensureVisible(create);
    await tester.tap(create);
    await tester.pumpAndSettle();
    expect(find.text('Register'), findsOneWidget);
    final signUp = find.text('Sign Up');
    await tester.ensureVisible(signUp);
    await tester.tap(signUp);
    await tester.pumpAndSettle();
    expect(find.text('This field is required'), findsNWidgets(3));
    expect(find.text('Enter a valid email address'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Recovery validates email, OTP, and matching passwords', (
    tester,
  ) async {
    await start(tester);
    await tester.tap(find.text('Forgot Password?'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Send code'));
    await tester.pumpAndSettle();
    expect(find.text('Enter a valid email address'), findsOneWidget);
    await tester.enterText(find.byType(TextFormField), 'student@example.com');
    await tester.tap(find.text('Send code'));
    await tester.pumpAndSettle();
    expect(find.text('OTP Verification'), findsOneWidget);
    for (var index = 0; index < 4; index++) {
      await tester.enterText(find.byType(TextField).at(index), '${index + 1}');
    }
    await tester.tap(find.text('Verify'));
    await tester.pumpAndSettle();
    expect(find.text('Create New Password'), findsOneWidget);
    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'new demo password');
    await tester.enterText(fields.at(1), 'other password');
    await tester.tap(find.text('Submit'));
    await tester.pumpAndSettle();
    expect(find.text('Passwords do not match'), findsOneWidget);
    await tester.enterText(fields.at(1), 'new demo password');
    await tester.tap(find.text('Submit'));
    await tester.pumpAndSettle();
    expect(find.text('Welcome back'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
