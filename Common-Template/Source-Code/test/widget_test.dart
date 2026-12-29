import 'package:flutter_test/flutter_test.dart';
import 'package:rainwater_calculator/app.dart';

void main() {
  testWidgets('App launches on ReadyBox splash screen', (tester) async {
    await tester.pumpWidget(const RainWaterApp());
    expect(find.text('ReadyBox'), findsOneWidget);
    expect(find.text('Be Prepared, Stay Safe.'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 1700));
    await tester.pumpAndSettle();
    expect(find.text('Welcome to ReadyBox'), findsOneWidget);
  });
}
