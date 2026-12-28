import 'package:ecomerce/screens/sign_in_screen.dart';
import 'package:ecomerce/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Sign in screen shows the Figma copy', (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData(fontFamily: 'Poppins'),
        home: const SignInScreen(),
      ),
    );
    expect(find.text('Welcome Back To Route'), findsOneWidget);
    expect(find.text('Please sign in with your mail'), findsOneWidget);
    expect(find.text('Login'), findsOneWidget);
    expect(kBlue, const Color(0xFF004182));
  });
}
