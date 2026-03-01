import 'package:flutter_test/flutter_test.dart';

import 'package:car_showcase/app/app.dart';

void main() {
  testWidgets('Car showcase home renders key sections', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('Discover your next premium drive'), findsOneWidget);
    expect(find.text('Taycan Turbo'), findsOneWidget);
    expect(find.text('Sports'), findsOneWidget);
  });
}
