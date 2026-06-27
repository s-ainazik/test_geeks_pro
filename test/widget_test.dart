import 'package:flutter_test/flutter_test.dart';

import 'package:test2/main.dart';

void main() {
  testWidgets('Cars list opens detail page', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Cars'), findsOneWidget);
    expect(find.text('Список автомобилей'), findsOneWidget);
    expect(find.text('Mercedes'), findsOneWidget);
    expect(find.text('Toyota Camry'), findsOneWidget);

    await tester.tap(find.text('Mercedes'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.text('Описание'), findsOneWidget);
    expect(find.text('Год выпуска: 2023'), findsOneWidget);
  });
}
