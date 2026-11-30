import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:eventhub/events.dart';
import 'package:eventhub/screens/booking.dart';
import 'package:eventhub/screens/payment.dart';
import 'package:eventhub/screens/my_tickets.dart';

void main() {
  testWidgets('Đặt hai vé, xác nhận và xem đơn demo', (tester) async {
    ticketOrders.clear();
    bookedEvents.clear();
    addTearDown(() {
      ticketOrders.clear();
      bookedEvents.clear();
    });
    await tester.pumpWidget(MaterialApp(
      initialRoute: '/home',
      routes: {
        '/home': (context) => Scaffold(body: Center(child: TextButton(
          onPressed: () => Navigator.pushNamed(context, '/booking', arguments: concert),
          child: const Text('Open booking'),
        ))),
        '/booking': (_) => const BookingScreen(),
        '/payment': (_) => const PaymentScreen(),
        '/tickets': (_) => const MyTicketsScreen(),
      },
    ));
    await tester.tap(find.text('Open booking'));
    await tester.pumpAndSettle();
    final plus = find.byIcon(Icons.add_circle_outline);
    await tester.ensureVisible(plus);
    await tester.tap(plus);
    await tester.pumpAndSettle();
    await tester.tap(find.text('CONTINUE'));
    await tester.pumpAndSettle();
    expect(find.text('Payment'), findsOneWidget);
    await tester.tap(find.text('CONFIRM DEMO ORDER'));
    await tester.pumpAndSettle();
    expect(find.text('My Tickets'), findsOneWidget);
    expect(ticketOrders.length, 1);
    expect(ticketOrders.single.booking.quantity, 2);
    expect(ticketOrders.single.booking.total, 240);
    expect(bookedEvents.contains(concert), isTrue);
    await tester.ensureVisible(find.text('View ticket'));
    await tester.tap(find.text('View ticket'));
    await tester.pumpAndSettle();
    expect(find.text('Ticket Details'), findsOneWidget);
    expect(find.text(ticketOrders.single.id), findsOneWidget);
  });
}
