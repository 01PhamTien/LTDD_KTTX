import 'package:flutter/material.dart';

import '../ui.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  final form = GlobalKey<FormState>();
  final name = TextEditingController();
  final email = TextEditingController();
  final pass = TextEditingController();
  final confirm = TextEditingController();

  @override
  void dispose() {
    for (final controller in [name, email, pass, confirm]) {
      controller.dispose();
    }
    super.dispose();
  }

  void _continueToVerification() {
    if (!form.currentState!.validate()) return;

    if (pass.text != confirm.text) {
      notice(context, 'Passwords do not match.');
      return;
    }

    Navigator.pushNamed(
      context,
      '/verify',
      arguments: {
        'email': email.text.trim(),
        'purpose': 'signup',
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
              'Sign up',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 22),
            AuthField('Full name', Icons.person_outline, name),
            AuthField(
              'abc@email.com',
              Icons.mail_outline,
              email,
              keyboard: TextInputType.emailAddress,
            ),
            AuthField('Your password', Icons.lock_outline, pass, secret: true),
            AuthField(
              'Confirm password',
              Icons.lock_outline,
              confirm,
              secret: true,
            ),
            const SizedBox(height: 20),
            ActionButton('SIGN UP', _continueToVerification),
            const SocialButtons(),
            Center(
              child: TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text.rich(
                  TextSpan(
                    text: 'Already have an account?  ',
                    style: TextStyle(color: ink),
                    children: [
                      TextSpan(
                        text: 'Signin',
                        style: TextStyle(color: blue),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
