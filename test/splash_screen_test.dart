import 'package:eventhub/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';

void main() {
 testWidgets('Khởi động và liên kết ba màn giới thiệu', (tester) async {
  await tester.pumpWidget(const EventHubApp());
  expect(find.bySemanticsLabel('EventHub'),findsOneWidget);
  await tester.pump(const Duration(seconds:2));
  await tester.pumpAndSettle();
  expect(find.text('Explore Upcoming and Nearby Events'),findsOneWidget);
  await tester.tap(find.text('Next'));
  await tester.pumpAndSettle();
  expect(find.text('Web Have Modern Events Calendar Feature'),findsOneWidget);
  await tester.tap(find.text('Next'));
  await tester.pumpAndSettle();
  expect(find.text('To Look Up More Events or Activities Nearby By Map'),findsOneWidget);
  await tester.tap(find.text('Next'));
  await tester.pumpAndSettle();
  expect(find.text('SIGN IN'),findsOneWidget);
 });
 testWidgets('Điều hướng trang chủ đến danh sách và chi tiết', (tester) async {
  await tester.pumpWidget(const EventHubApp());
  await tester.pump(const Duration(seconds:2));await tester.pumpAndSettle();
  await tester.tap(find.text('Skip'));await tester.pumpAndSettle();
  await tester.enterText(find.byType(TextFormField).at(0),'demo@example.com');
  await tester.enterText(find.byType(TextFormField).at(1),'123456');
  await tester.ensureVisible(find.text('SIGN IN'));
  await tester.tap(find.text('SIGN IN'));await tester.pumpAndSettle();
  expect(find.text('Upcoming Events'),findsOneWidget);
  await tester.tap(find.text('See All ›').first);await tester.pumpAndSettle();
  expect(find.text('Events'),findsOneWidget);
  await tester.tap(find.text('Jo Malone London’s Mother’s Day Presents'));await tester.pumpAndSettle();
  expect(find.text('Event Details'),findsOneWidget);
 });
}
