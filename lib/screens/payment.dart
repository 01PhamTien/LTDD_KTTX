import 'package:flutter/material.dart';
import '../events.dart';
import '../ui.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  String method = 'Demo card';
  bool confirmed = false;

  void _confirm(BookingDraft draft) {
    if (confirmed) return;
    setState(() => confirmed = true);
    final order = confirmDemoBooking(draft, method);
    Navigator.pushNamedAndRemoveUntil(
      context,
      '/tickets',
      ModalRoute.withName('/home'),
      arguments: order,
    );
  }

  @override
  Widget build(BuildContext context) {
    final arg = ModalRoute.of(context)?.settings.arguments;
    if (arg is! BookingDraft) {
      return Scaffold(
        appBar: AppBar(title: const Text('Payment')),
        body: Center(child: TextButton(onPressed: () => Navigator.pushReplacementNamed(context, '/events'), child: const Text('Choose an event first'))),
      );
    }
    final draft = arg;
    return Scaffold(
      appBar: AppBar(title: const Text('Payment', style: TextStyle(fontWeight: FontWeight.w600))),
      body: ListView(padding: const EdgeInsets.all(24), children: [
        const Text('Order Summary', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(color: const Color(0xFFF4F4FF), borderRadius: BorderRadius.circular(16)),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(draft.event.name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
            const SizedBox(height: 10),
            Text(draft.event.date, style: const TextStyle(color: muted)),
            const SizedBox(height: 16),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Text('Standard ticket × ${draft.quantity}'),
              Text('\$${draft.total}', style: const TextStyle(color: blue, fontWeight: FontWeight.w600)),
            ]),
            const Divider(height: 28),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              const Text('Total', style: TextStyle(fontWeight: FontWeight.w600)),
              Text('\$${draft.total}', style: const TextStyle(fontSize: 22, color: blue, fontWeight: FontWeight.bold)),
            ]),
          ]),
        ),
        const SizedBox(height: 30),
        const Text('Payment Method', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
        const SizedBox(height: 12),
        for (final item in [('Demo card', Icons.credit_card), ('Pay at venue (demo)', Icons.account_balance_wallet_outlined)])
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Material(
              color: Colors.white,
              shape: RoundedRectangleBorder(side: BorderSide(color: method == item.$1 ? blue : const Color(0xFFE4E5EF)), borderRadius: BorderRadius.circular(12)),
              child: ListTile(
                leading: Icon(item.$2, color: blue),
                title: Text(item.$1),
                trailing: Icon(method == item.$1 ? Icons.radio_button_checked : Icons.radio_button_unchecked, color: method == item.$1 ? blue : muted),
                onTap: () => setState(() => method = item.$1),
              ),
            ),
          ),
        const SizedBox(height: 16),
        const Text('This is a classroom demo. No real payment is processed and no card details are collected.', textAlign: TextAlign.center, style: TextStyle(color: muted, fontSize: 13, height: 1.5)),
      ]),
      bottomNavigationBar: SafeArea(child: Padding(padding: const EdgeInsets.all(20), child: ActionButton('CONFIRM DEMO ORDER', () => _confirm(draft)))),
    );
  }
}
