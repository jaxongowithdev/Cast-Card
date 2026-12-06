import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:user_screen/user_screen.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('welcome opens the shelf, cupboards, and door', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const ProviderScope(child: UserScreen()));
    await tester.pumpAndSettle();

    expect(find.text('Jar Row'), findsOneWidget);
    expect(find.text('Open the shelf'), findsOneWidget);
    expect(find.text('SKIP'), findsOneWidget);

    await tester.tap(find.text('Open the shelf'));
    await tester.pumpAndSettle();

    expect(find.text('this week’s meals'), findsOneWidget);
    expect(find.text('THE CUPBOARDS'), findsOneWidget);
    expect(find.text('No jars on the shelf yet.'), findsOneWidget);
    expect(find.text('add a jar →'), findsOneWidget);
    expect(find.text('RUNNING LOW'), findsOneWidget);
    expect(find.textContaining('Sunday shop'), findsOneWidget);

    await tester.tap(find.text('JARS'));
    await tester.pumpAndSettle();
    expect(find.text('No cupboards yet'), findsOneWidget);
    expect(
      find.text('Start a dry cupboard, a cold shelf, or a spice rack.'),
      findsOneWidget,
    );

    await tester.tap(find.text('STAR'));
    await tester.pumpAndSettle();
    expect(find.text('Nothing pinned'), findsOneWidget);

    await tester.tap(find.text('LIST'));
    await tester.pumpAndSettle();
    expect(find.text('Nothing to buy'), findsOneWidget);

    await tester.tap(find.text('DOOR'));
    await tester.pumpAndSettle();
    expect(find.text('Warm linen'), findsOneWidget);
    expect(find.text('After dark'), findsOneWidget);
    expect(find.text('Match the phone'), findsOneWidget);
    expect(find.text('Export shelf'), findsOneWidget);
    expect(find.text('Restore shelf'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Version 1.0.0  ·  Offline pantry list'),
      120,
    );
    expect(find.text('Version 1.0.0  ·  Offline pantry list'), findsOneWidget);
    expect(find.text('No account. No tracking. Local only.'), findsOneWidget);
  });

  testWidgets('a cupboard can hold a jar on the week', (tester) async {
    tester.view.physicalSize = const Size(430, 2600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const ProviderScope(child: UserScreen()));
    await tester.pumpAndSettle();
    await tester.tap(find.text('SKIP'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('+ new cupboard'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).first, 'North pantry');
    await tester.tap(find.text('save this cupboard →'));
    await tester.pumpAndSettle();

    expect(find.text('North pantry'), findsWidgets);

    await tester.tap(find.text('add a jar →'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).first, 'Oat tin');
    await tester.tap(find.text('save this jar →'));
    await tester.pumpAndSettle();

    expect(find.text('Oat tin'), findsOneWidget);
    expect(find.text('No jars on the shelf yet.'), findsNothing);
  });
}
