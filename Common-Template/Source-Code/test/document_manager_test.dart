import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:rainwater_calculator/models/document_record.dart';
import 'package:rainwater_calculator/screens/document_manager_screen.dart';

void main() {
  test('DocumentRecord masks sensitive reference numbers and checks expiry', () {
    final now = DateTime(2026, 12, 30);
    final doc = DocumentRecord(
      id: 'd1',
      title: 'Passport',
      category: 'Identity',
      referenceNumber: 'K9876543',
      expiryDate: DateTime(2027, 1, 10),
    );

    expect(doc.maskedReference, '•••• 6543');
    expect(doc.isExpiredAt(now), isFalse);
    expect(doc.isExpiringSoonAt(now), isTrue);
  });

  testWidgets('DocumentManagerScreen masks and reveals reference number',
      (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: DocumentManagerScreen(
          initialDocuments: [
            DocumentRecord(
              id: 'd1',
              title: 'Passport',
              category: 'Identity',
              referenceNumber: 'K9876543',
              expiryDate: DateTime(2028, 1, 1),
            ),
          ],
        ),
      ),
    );

    expect(find.text('•••• 6543'), findsOneWidget);
    expect(find.text('K9876543'), findsNothing);

    await tester.tap(find.byKey(const Key('reveal_d1')));
    await tester.pump();
    expect(find.text('K9876543'), findsOneWidget);
  });
}
