import 'package:eventhub/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Màn hình khởi động hiển thị logo EventHub', (tester) async {
    await tester.pumpWidget(const EventHubApp());
    expect(find.bySemanticsLabel('EventHub'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
