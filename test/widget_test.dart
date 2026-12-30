import 'package:flutter_test/flutter_test.dart';
import 'package:little_genius/main.dart';

void main() {
  testWidgets('Little Genius app loads', (WidgetTester tester) async {
    await tester.pumpWidget(const LittleGeniusApp());

    expect(find.text('Little Genius'), findsOneWidget);
  });
}