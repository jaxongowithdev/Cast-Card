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

    expect(find.text('Loom Card'), findsOneWidget);
    expect(find.text('Cast on'), findsOneWidget);
    expect(find.text('SKIP'), findsOneWidget);

    await tester.tap(find.text('Cast on'));
    await tester.pumpAndSettle();

    expect(find.text('this week’s knits'), findsOneWidget);
    expect(find.text('THE WORKS'), findsOneWidget);
    expect(find.text('No projects on the needles yet.'), findsOneWidget);
    expect(find.text('cast on >'), findsOneWidget);
    expect(find.text('ON THE NEEDLES'), findsOneWidget);
    expect(find.textContaining('weekend'), findsOneWidget);

    await tester.tap(find.text('WORK'));
    await tester.pumpAndSettle();
    expect(find.text('No works yet'), findsOneWidget);
    expect(
      find.text('Start a scarf, a pair of socks, or a sweater.'),
      findsOneWidget,
    );

    await tester.tap(find.text('PIN'));
    await tester.pumpAndSettle();
    expect(find.text('Nothing pinned'), findsOneWidget);

    await tester.tap(find.text('ROW'));
    await tester.pumpAndSettle();
    expect(find.text('The row is clear'), findsOneWidget);

    await tester.tap(find.text('HOOK'));
    await tester.pumpAndSettle();
    expect(find.text('Day wool'), findsOneWidget);
    expect(find.text('Lamp light'), findsOneWidget);
    expect(find.text('Match the phone'), findsOneWidget);
    expect(find.text('Export cards'), findsOneWidget);
    expect(find.text('Restore cards'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Version 1.0.0  ·  Offline knitting list'),
      120,
    );
    expect(find.text('Version 1.0.0  ·  Offline knitting list'), findsOneWidget);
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

    await tester.tap(find.text('+ new work'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).first, 'Grey wool');
    await tester.tap(find.text('save this work >'));
    await tester.pumpAndSettle();

    expect(find.text('Grey wool'), findsWidgets);

    await tester.tap(find.text('cast on >'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).first, 'Rib row');
    await tester.tap(find.text('save this project >'));
    await tester.pumpAndSettle();

    expect(find.text('Rib row'), findsOneWidget);
    expect(find.text('No projects on the needles yet.'), findsNothing);
  });
}
