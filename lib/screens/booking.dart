import 'package:flutter/material.dart';
import '../events.dart';
import '../ui.dart';

class BookingScreen extends StatefulWidget {
  const BookingScreen({super.key});
  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  int quantity = 1;
  static const int unitPrice = 120;

  @override
  Widget build(BuildContext context) {
    final arg = ModalRoute.of(context)?.settings.arguments;
    final event = arg is EventItem ? arg : concert;
    return Scaffold(
      appBar: AppBar(title: const Text('Book Ticket', style: TextStyle(fontWeight: FontWeight.w600))),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          ClipRRect(borderRadius: BorderRadius.circular(16), child: LocalArt(event == concert ? 'concert' : event.art, height: 156)),
          const SizedBox(height: 20),
          Text(event.name, style: const TextStyle(fontSize: 23, fontWeight: FontWeight.w600, color: ink)),
          const SizedBox(height: 12),
          Text(event.date, style: const TextStyle(color: muted)),
          const SizedBox(height: 6),
          Text(event.location, style: const TextStyle(color: muted)),
          const SizedBox(height: 30),
          const Text('Select Ticket', style: TextStyle(fontSize: 19, fontWeight: FontWeight.w600)),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(border: Border.all(color: const Color(0xFFE4E5EF)), borderRadius: BorderRadius.circular(15)),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('Standard Ticket', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 17)),
              const SizedBox(height: 8),
              const Text(r'$120 / ticket', style: TextStyle(color: blue)),
              const SizedBox(height: 16),
              Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                IconButton(onPressed: quantity > 1 ? () => setState(() => quantity--) : null, icon: const Icon(Icons.remove_circle_outline)),
                SizedBox(width: 48, child: Text('$quantity', textAlign: TextAlign.center, style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w600))),
                IconButton(onPressed: quantity < 10 ? () => setState(() => quantity++) : null, icon: const Icon(Icons.add_circle_outline, color: blue)),
              ]),
            ]),
          ),
          const SizedBox(height: 24),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            const Text('Total', style: TextStyle(fontSize: 17)),
            Text('\$${quantity * unitPrice}', style: const TextStyle(fontSize: 23, fontWeight: FontWeight.bold, color: blue)),
          ]),
          const SizedBox(height: 8),
          const Text('Demo ticket price. No real charge.', style: TextStyle(color: muted, fontSize: 12)),
        ],
      ),
      bottomNavigationBar: SafeArea(child: Padding(padding: const EdgeInsets.all(20), child: ActionButton('CONTINUE', () {
        Navigator.pushNamed(context, '/payment', arguments: BookingDraft(event, quantity, unitPrice));
      }))),
    );
  }
}
