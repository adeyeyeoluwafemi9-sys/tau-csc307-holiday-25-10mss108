import 'package:app2_unit_converter/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('adds a course and keeps it across tabs', (tester) async {
    await tester.pumpWidget(const StudentToolsApp());
    await tester.tap(find.text('CGPA'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byKey(const Key('units')), '3');
    await tester.ensureVisible(find.text('Add course'));
    await tester.tap(find.text('Add course'));
    await tester.pumpAndSettle();
    expect(find.text('5.00'), findsOneWidget);

    await tester.tap(find.text('Converter'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('CGPA'));
    await tester.pumpAndSettle();
    expect(find.text('5.00'), findsOneWidget);
  });

  testWidgets('validates, removes and undoes at 360 wide', (tester) async {
    tester.view.physicalSize = const Size(360, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    Future<void> tapVisible(Finder finder) async {
      await tester.ensureVisible(finder);
      await tester.pumpAndSettle();
      await tester.tap(finder);
      await tester.pumpAndSettle();
    }

    await tester.pumpWidget(const StudentToolsApp());
    await tapVisible(find.text('CGPA'));
    await tapVisible(find.text('Add course'));
    expect(find.text('Required'), findsOneWidget);

    await tester.enterText(find.byKey(const Key('units')), '2');
    await tapVisible(find.text('Add course'));
    await tapVisible(find.byTooltip('Remove course'));
    expect(find.text('No courses yet'), findsOneWidget);

    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();
    expect(find.text('5.00'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('shows a live conversion', (tester) async {
    await tester.pumpWidget(const StudentToolsApp());
    await tester.enterText(find.byType(TextField), '100');
    await tester.pumpAndSettle();
    expect(find.text('212 °F'), findsOneWidget);
  });
}
