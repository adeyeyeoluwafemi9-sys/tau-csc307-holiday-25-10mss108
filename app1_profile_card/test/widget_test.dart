import 'package:files_demo_app_new/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('switch changes the theme and contact copies', (tester) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    String? copied;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        if (call.method == 'Clipboard.setData') {
          copied = (call.arguments as Map)['text'] as String?;
        }
        return null;
      },
    );

    await tester.pumpWidget(const StudentIdApp());
    expect(find.text('AS'), findsOneWidget);

    await tester.tap(find.byType(Switch));
    await tester.pumpAndSettle();
    final context = tester.element(find.byType(Scaffold));
    expect(Theme.of(context).brightness, Brightness.dark);

    await tester.ensureVisible(find.text('Email'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Email'));
    await tester.pump();
    expect(copied, 'ada.student@example.com');
    expect(find.text('Copied email to clipboard'), findsOneWidget);
  });

  for (final width in [360.0, 430.0, 1280.0]) {
    testWidgets('lays out without overflow at $width wide', (tester) async {
      tester.view.physicalSize = Size(width, 800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(const StudentIdApp());
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });
  }
}
