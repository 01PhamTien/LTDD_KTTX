import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../ui.dart';

class Verification extends StatefulWidget {
  const Verification({super.key});

  @override
  State<Verification> createState() => _VerificationState();
}

class _VerificationState extends State<Verification> {
  static const String demoCode = '1234';

  final List<TextEditingController> fields =
      List.generate(4, (_) => TextEditingController());
  final List<FocusNode> focusNodes = List.generate(4, (_) => FocusNode());

  Timer? timer;
  int seconds = 20;
  String email = '';
  String purpose = 'signup';
  bool routeArgumentsRead = false;

  @override
  void initState() {
    super.initState();
    _startTimer(refresh: false);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (routeArgumentsRead) return;

    final args = ModalRoute.of(context)?.settings.arguments;
    if (args is Map) {
      final routeEmail = args['email'];
      final routePurpose = args['purpose'];
      if (routeEmail is String) email = routeEmail.trim();
      if (routePurpose is String) purpose = routePurpose;
    }
    routeArgumentsRead = true;
  }

  void _startTimer({bool refresh = true}) {
    timer?.cancel();
    if (refresh) {
      setState(() => seconds = 20);
    } else {
      seconds = 20;
    }

    timer = Timer.periodic(const Duration(seconds: 1), (currentTimer) {
      if (!mounted) {
        currentTimer.cancel();
        return;
      }

      if (seconds <= 1) {
        currentTimer.cancel();
        setState(() => seconds = 0);
      } else {
        setState(() => seconds -= 1);
      }
    });
  }

  void _verify(BuildContext context) {
    final enteredCode = fields.map((field) => field.text).join();

    if (enteredCode.length != 4) {
      notice(context, 'Please enter all 4 digits.');
      return;
    }

    if (enteredCode != demoCode) {
      for (final field in fields) {
        field.clear();
      }
      focusNodes.first.requestFocus();
      notice(context, 'Incorrect demo code. Enter 1234.');
      return;
    }

    final message = purpose == 'reset'
        ? 'Demo verification complete. Password reset is not connected to a server.'
        : 'Demo email verification complete. You can now sign in.';

    notice(context, message);
    replace(context, '/login');
  }

  @override
  void dispose() {
    timer?.cancel();
    for (final field in fields) {
      field.dispose();
    }
    for (final focusNode in focusNodes) {
      focusNode.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final destination = email.isEmpty ? 'your email address' : email;

    return AuthShell(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Verification',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 15),
          Text(
            'This is a local demo for\n$destination. No SMS or email is sent.',
            style: const TextStyle(fontSize: 15, height: 1.8),
          ),
          const SizedBox(height: 8),
          const Text(
            'DEMO CODE: 1234',
            style: TextStyle(
              color: blue,
              fontSize: 13,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 26),
          Row(
            children: List.generate(
              4,
              (index) => Expanded(
                child: Center(
                  child: SizedBox(
                    width: 55,
                    height: 68,
                    child: TextField(
                      controller: fields[index],
                      focusNode: focusNodes[index],
                      autofocus: index == 0,
                      textAlign: TextAlign.center,
                      keyboardType: TextInputType.number,
                      textInputAction: index == 3
                          ? TextInputAction.done
                          : TextInputAction.next,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(1),
                      ],
                      style: const TextStyle(
                        fontSize: 23,
                        fontWeight: FontWeight.bold,
                      ),
                      decoration: InputDecoration(
                        hintText: '–',
                        counterText: '',
                        contentPadding: EdgeInsets.zero,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(color: blue, width: 1.5),
                        ),
                      ),
                      onChanged: (value) {
                        if (value.isNotEmpty && index < 3) {
                          focusNodes[index + 1].requestFocus();
                        } else if (value.isEmpty && index > 0) {
                          focusNodes[index - 1].requestFocus();
                        } else if (value.isNotEmpty && index == 3) {
                          focusNodes[index].unfocus();
                        }
                      },
                      onSubmitted: (_) {
                        if (index == 3) _verify(context);
                      },
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 40),
          ActionButton('CONTINUE', () => _verify(context)),
          const SizedBox(height: 20),
          Center(
            child: TextButton(
              onPressed: seconds == 0
                  ? () {
                      _startTimer();
                      notice(
                        context,
                        'Demo code is still 1234. No SMS or email is sent.',
                      );
                    }
                  : null,
              child: Text(
                seconds == 0
                    ? 'Resend demo code'
                    : 'Re-send code in  0:${seconds.toString().padLeft(2, '0')}',
              ),
            ),
          ),
        ],
      ),
    );
  }
}
