import 'package:flutter_test/flutter_test.dart';

import 'package:bizcard_cloud/main.dart';

void main() {
  testWidgets('The form does not accept a card without a name', (tester) async {
    await tester.pumpWidget(const BizCardApp());

    final button = find.text('צור כרטיס').last;
    await tester.ensureVisible(button);
    await tester.tap(button);
    await tester.pumpAndSettle();

    expect(find.text('חובה למלא שם'), findsOneWidget);
  });
}
