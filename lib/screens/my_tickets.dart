import 'package:flutter/material.dart';
import '../events.dart';
import '../ui.dart';

class MyTicketsScreen extends StatelessWidget {
  const MyTicketsScreen({super.key});

  void _showTicket(BuildContext context, TicketOrder order) {
    final booking = order.booking;
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Ticket Details', textAlign: TextAlign.center),
        content: SingleChildScrollView(child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Icon(Icons.confirmation_number_outlined, size: 56, color: blue),
            const SizedBox(height: 14),
            Text(booking.event.name, textAlign: TextAlign.center, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
            const SizedBox(height: 12),
            Text(booking.event.date, textAlign: TextAlign.center),
            const SizedBox(height: 6),
            Text(booking.event.location, textAlign: TextAlign.center),
            const Divider(height: 28),
            Text('Quantity: ${booking.quantity}'),
            Text('Total: \$${booking.total}'),
            Text('Payment: ${order.method}'),
            const SizedBox(height: 14),
            const Text('Booking reference', style: TextStyle(color: muted)),
            SelectableText(order.id, textAlign: TextAlign.center, style: const TextStyle(color: blue, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            const Text('Demo ticket only. Not valid for admission.', textAlign: TextAlign.center, style: TextStyle(color: muted, fontSize: 12)),
          ],
        )),
        actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('CLOSE'))],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final recentOrder = ModalRoute.of(context)?.settings.arguments;
    return Scaffold(
      appBar: AppBar(title: const Text('My Tickets', style: TextStyle(fontWeight: FontWeight.w600))),
      body: ticketOrders.isEmpty
          ? Center(child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                const Icon(Icons.confirmation_number_outlined, size: 96, color: Color(0xFFBFC7FF)),
                const SizedBox(height: 24),
                const Text('No Tickets Yet', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600)),
                const SizedBox(height: 10),
                const Text('Explore events and book your first ticket.', textAlign: TextAlign.center, style: TextStyle(color: muted)),
                const SizedBox(height: 30),
                ActionButton('EXPLORE EVENTS', () => Navigator.pushNamed(context, '/events')),
              ]),
            ))
          : ListView(
              padding: const EdgeInsets.all(24),
              children: [
                if (recentOrder is TicketOrder) ...[
                  const Icon(Icons.check_circle, size: 64, color: Color(0xFF29D697)),
                  const SizedBox(height: 10),
                  const Text('Booking Successful!', textAlign: TextAlign.center, style: TextStyle(fontSize: 23, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 8),
                  const Text('Your demo ticket is ready.', textAlign: TextAlign.center, style: TextStyle(color: muted)),
                  const SizedBox(height: 24),
                ],
                for (final order in ticketOrders.reversed)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: Material(
                      color: Colors.white,
                      shape: RoundedRectangleBorder(side: const BorderSide(color: Color(0xFFE4E5EF)), borderRadius: BorderRadius.circular(16)),
                      clipBehavior: Clip.antiAlias,
                      child: InkWell(
                        onTap: () => _showTicket(context, order),
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          LocalArt(order.booking.event == concert ? 'concert' : order.booking.event.art, width: double.infinity, height: 132),
                          Padding(
                            padding: const EdgeInsets.all(14),
                            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                              Text(order.booking.event.date, style: const TextStyle(color: blue, fontSize: 12)),
                              const SizedBox(height: 6),
                              Text(order.booking.event.name, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 17)),
                              const SizedBox(height: 6),
                              Text(order.booking.event.location, style: const TextStyle(color: muted, fontSize: 13)),
                              const Divider(height: 24),
                              Row(children: [
                                Expanded(child: Text('${order.booking.quantity} ticket(s) · \$${order.booking.total}')),
                                const Text('View ticket', style: TextStyle(color: blue, fontWeight: FontWeight.w600)),
                                const Icon(Icons.chevron_right, size: 18, color: blue),
                              ]),
                            ]),
                          ),
                        ]),
                      ),
                    ),
                  ),
              ],
            ),
    );
  }
}
