import 'package:flutter/material.dart';

import '../ui.dart';

class ResetPassword extends StatefulWidget {
  const ResetPassword({super.key});

  @override
  State<ResetPassword> createState() => _ResetPasswordState();
}

class _ResetPasswordState extends State<ResetPassword> {
  final form = GlobalKey<FormState>();
  final email = TextEditingController();

  @override
  void dispose() {
    email.dispose();
    super.dispose();
  }

  void _continueToVerification() {
    if (!form.currentState!.validate()) return;

    Navigator.pushNamed(
      context,
      '/verify',
      arguments: {
        'email': email.text.trim(),
        'purpose': 'reset',
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return AuthShell(
      child: Form(
        key: form,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Resset Password',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 15),
            const Text(
              'Please enter your email address to\nrequest a password reset',
              style: TextStyle(fontSize: 15, height: 1.8),
            ),
            const SizedBox(height: 25),
            AuthField(
              'abc@email.com',
              Icons.mail_outline,
              email,
              keyboard: TextInputType.emailAddress,
              autofocus: true,
            ),
            const SizedBox(height: 20),
            ActionButton('SEND', _continueToVerification),
          ],
        ),
      ),
    );
  }
}
