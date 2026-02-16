import 'package:flutter_test/flutter_test.dart';
import 'package:fortune_app/main.dart';

void main() {
  testWidgets('app renders title and reveal button', (WidgetTester tester) async {
    await tester.pumpWidget(const FortuneApp());

    expect(find.text('Fortune Cursor'), findsOneWidget);
    expect(find.text('Reveal Fortune'), findsOneWidget);

    await tester.tap(find.text('Reveal Fortune'));
    await tester.pump();

    expect(find.textContaining('Category:'), findsOneWidget);
  });
}
