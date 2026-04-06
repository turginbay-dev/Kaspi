import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kaspi_gov_mockup/main.dart';

void main() {
  testWidgets('renders Kaspi government services mockup', (tester) async {
    await tester.pumpWidget(const KaspiGovApp());
    await tester.pumpAndSettle();

    expect(find.text('Госуслуги'), findsWidgets);
    expect(find.text('Поиск справок, статусов и платежей'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Категории'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();

    expect(find.text('Категории'), findsOneWidget);
    expect(find.text('Цифровые документы'), findsOneWidget);
  });
}
