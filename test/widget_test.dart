import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_thai_hotline_app/main.dart';

void main() {
  testWidgets('app opens on the hotline splash screen', (tester) async {
    await tester.pumpWidget(const HotlineApp());

    expect(find.text('THAI HOTLINE APP\nสายด่วน'), findsOneWidget);

    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    expect(find.text('สายด่วน THAILAND'), findsOneWidget);
  });
}
