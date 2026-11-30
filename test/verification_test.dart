import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:eventhub/screens/verification.dart';

void main() {
  testWidgets('Verification uses the submitted email and accepts demo OTP',
      (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        routes: {
          '/verify': (_) => const Verification(),
          '/login': (_) => const Scaffold(
                body: Center(child: Text('Sign in destination')),
              ),
        },
        home: Builder(
          builder: (context) => Scaffold(
            body: Center(
              child: TextButton(
                onPressed: () {
                  Navigator.pushNamed(
                    context,
                    '/verify',
                    arguments: {
                      'email': 'student@example.com',
                      'purpose': 'signup',
                    },
                  );
                },
                child: const Text('Open verification'),
              ),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Open verification'));
    await tester.pumpAndSettle();

    expect(find.textContaining('student@example.com'), findsOneWidget);
    expect(find.text('DEMO CODE: 1234'), findsOneWidget);
    expect(find.textContaining('+1 2620 0323 7631'), findsNothing);

    final inputs = find.byType(TextField);
    expect(inputs, findsNWidgets(4));

    for (var index = 0; index < 4; index++) {
      await tester.enterText(inputs.at(index), '1234'[index]);
    }

    await tester.tap(find.text('CONTINUE'));
    await tester.pumpAndSettle();

    expect(find.text('Sign in destination'), findsOneWidget);
  });
}
