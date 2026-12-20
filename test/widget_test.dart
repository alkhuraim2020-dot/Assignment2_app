
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/main.dart';

void main() {
  testWidgets('Assignment app smoke test', (tester) async {
    await tester.pumpWidget(const AssignmentApp());

    expect(find.text('Flutter Assignment 2'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);
    expect(find.text('Catalog'), findsOneWidget);
    expect(find.text('Registration'), findsOneWidget);
  });
}
