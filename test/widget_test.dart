import 'package:exemple_i18n/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('cart counter can increase and decrease', (tester) async {
    await tester.pumpWidget(const MyApp(locale: Locale('ca')));
    await tester.pumpAndSettle();

    expect(find.text('No hi ha productes al carret'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    expect(find.text('Hi ha 1 producte al carret'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.remove));
    await tester.pump();

    expect(find.text('No hi ha productes al carret'), findsOneWidget);
  });
}
