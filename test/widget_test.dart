import 'package:classswork3/app.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Dashboard shows four pages', (tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Dashboard'), findsOneWidget);
    expect(find.text('Arithmetic'), findsOneWidget);
    expect(find.text('Area of Circle'), findsOneWidget);
    expect(find.text('Simple Interest'), findsOneWidget);
    expect(find.text('Student Details'), findsOneWidget);
  });
}
