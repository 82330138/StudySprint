
import 'package:flutter_test/flutter_test.dart';
import 'package:study_sprint/main.dart';

void main() {
  testWidgets('StudySprint opens correctly', (tester) async {
    await tester.pumpWidget(const StudySprintApp());

    expect(
      find.text('Plan Your Study Session'),
      findsOneWidget,
    );

    expect(
      find.text('Create Study Plan'),
      findsOneWidget,
    );
  });
}
