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

    expect(find.text('Cast Card'), findsOneWidget);
    expect(find.text('Open the box'), findsOneWidget);
    expect(find.text('SKIP'), findsOneWidget);

    await tester.tap(find.text('Open the box'));
    await tester.pumpAndSettle();

    expect(find.text('this week’s water'), findsOneWidget);
    expect(find.text('THE BOXES'), findsOneWidget);
    expect(find.text('No lures in the box yet.'), findsOneWidget);
    expect(find.text('tie a lure >'), findsOneWidget);
    expect(find.text('ON THE LINE'), findsOneWidget);
    expect(find.textContaining('Saturday'), findsOneWidget);

    await tester.tap(find.text('BOX'));
    await tester.pumpAndSettle();
    expect(find.text('No boxes yet'), findsOneWidget);
    expect(
      find.text('Start a spoon box, a fly box, or a jig box.'),
      findsOneWidget,
    );

    await tester.tap(find.text('PIN'));
    await tester.pumpAndSettle();
    expect(find.text('Nothing starred'), findsOneWidget);

    await tester.tap(find.text('TRIP'));
    await tester.pumpAndSettle();
    expect(find.text('The queue is clear'), findsOneWidget);

    await tester.tap(find.text('DOCK'));
    await tester.pumpAndSettle();
    expect(find.text('Day water'), findsOneWidget);
    expect(find.text('Night dock'), findsOneWidget);
    expect(find.text('Match the phone'), findsOneWidget);
    expect(find.text('Export box'), findsOneWidget);
    expect(find.text('Restore box'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Version 1.0.0  ·  Offline tackle log'),
      120,
    );
    expect(find.text('Version 1.0.0  ·  Offline tackle log'), findsOneWidget);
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

    await tester.tap(find.text('+ new box'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).first, 'Cedar');
    await tester.tap(find.text('save this box >'));
    await tester.pumpAndSettle();

    expect(find.text('Cedar'), findsWidgets);

    await tester.tap(find.text('tie a lure >'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).first, 'Silver spoon');
    await tester.tap(find.text('save this lure >'));
    await tester.pumpAndSettle();

    expect(find.text('Silver spoon'), findsOneWidget);
    expect(find.text('No lures in the box yet.'), findsNothing);
  });
}
