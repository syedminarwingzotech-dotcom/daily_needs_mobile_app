import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:daily_needs_mobile_app/src/core/components/index.dart';

void main() {
  testWidgets('DnPrimaryButton handles tap, disabled, and loading states', (
    WidgetTester tester,
  ) async {
    var taps = 0;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Column(
            children: [
              DnPrimaryButton(
                text: 'Submit',
                onPressed: () => taps++,
              ),
              DnPrimaryButton(
                text: 'Disabled',
                isEnabled: false,
                onPressed: () => taps++,
              ),
              DnPrimaryButton(
                text: 'Loading',
                isLoading: true,
                onPressed: () => taps++,
              ),
            ],
          ),
        ),
      ),
    );

    await tester.tap(find.text('Submit'));
    await tester.tap(find.text('Disabled'));
    expect(taps, 1);

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(find.text('Loading'), findsNothing);
  });

  testWidgets('DnBorderedButton and DnTextButton trigger callbacks', (
    WidgetTester tester,
  ) async {
    var borderedTapped = false;
    var textTapped = false;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Column(
            children: [
              DnBorderedButton(
                text: 'Create account',
                onPressed: () => borderedTapped = true,
              ),
              DnTextButton(
                text: 'Skip',
                onPressed: () => textTapped = true,
              ),
            ],
          ),
        ),
      ),
    );

    await tester.tap(find.text('Create account'));
    await tester.tap(find.text('Skip'));

    expect(borderedTapped, isTrue);
    expect(textTapped, isTrue);
  });

  testWidgets('DnTextField renders label, error, and password toggle', (
    WidgetTester tester,
  ) async {
    final controller = TextEditingController();

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: DnTextField(
            label: 'Password',
            hintText: 'Enter password',
            isPassword: true,
            controller: controller,
            errorText: 'Required field',
          ),
        ),
      ),
    );

    expect(find.text('Password'), findsOneWidget);
    expect(find.text('Required field'), findsOneWidget);
    expect(find.byIcon(Icons.visibility_off_outlined), findsOneWidget);

    await tester.tap(find.byIcon(Icons.visibility_off_outlined));
    await tester.pump();

    expect(find.byIcon(Icons.visibility_outlined), findsOneWidget);
    controller.dispose();
  });
}
