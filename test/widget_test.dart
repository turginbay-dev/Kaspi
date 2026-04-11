import 'package:flutter_test/flutter_test.dart';
import 'package:kaspi_gov_mockup/main.dart';

void main() {
  testWidgets('opens identity document screen from gosuslugi', (tester) async {
    await tester.pumpWidget(const KaspiMockupApp());
    await tester.pumpAndSettle();

    expect(find.text('Поиск по Kaspi.kz'), findsOneWidget);
    expect(find.text('Госуслуги'), findsOneWidget);

    await tester.tap(find.text('Госуслуги'));
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pump(const Duration(seconds: 8));
    await tester.pumpAndSettle();

    expect(find.text('Все услуги'), findsOneWidget);
    expect(find.text('Мои заявки'), findsOneWidget);

    await tester.tap(find.textContaining('Удостоверение'));
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pump(const Duration(seconds: 8));
    await tester.pumpAndSettle();

    expect(find.text('Удостоверение личности'), findsOneWidget);
    expect(find.text('Документ'), findsOneWidget);
    expect(find.text('Реквизиты'), findsOneWidget);
    expect(find.text('Предъявить документ'), findsOneWidget);
  });
}
