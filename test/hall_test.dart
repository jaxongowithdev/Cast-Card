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

    expect(find.text('Kiln Note'), findsOneWidget);
    expect(find.text('Light the kiln'), findsOneWidget);
    expect(find.text('SKIP'), findsOneWidget);

    await tester.tap(find.text('Light the kiln'));
    await tester.pumpAndSettle();

    expect(find.text('this week’s firing'), findsOneWidget);
    expect(find.text('THE SHELVES'), findsOneWidget);
    expect(find.text('No pots on the shelf yet.'), findsOneWidget);
    expect(find.text('throw a pot >'), findsOneWidget);
    expect(find.text('IN THE KILN'), findsOneWidget);
    expect(find.textContaining('Saturday'), findsOneWidget);

    await tester.tap(find.text('SHELF'));
    await tester.pumpAndSettle();
    expect(find.text('No shelves yet'), findsOneWidget);
    expect(
      find.text('Start a mug shelf, a bowl shelf, or a vase shelf.'),
      findsOneWidget,
    );

    await tester.tap(find.text('PIN'));
    await tester.pumpAndSettle();
    expect(find.text('Nothing starred'), findsOneWidget);

    await tester.tap(find.text('FIRE'));
    await tester.pumpAndSettle();
    expect(find.text('The queue is clear'), findsOneWidget);

    await tester.tap(find.text('DOOR'));
    await tester.pumpAndSettle();
    expect(find.text('Day clay'), findsOneWidget);
    expect(find.text('Night kiln'), findsOneWidget);
    expect(find.text('Match the phone'), findsOneWidget);
    expect(find.text('Export kiln'), findsOneWidget);
    expect(find.text('Restore kiln'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Version 1.0.0  ·  Offline kiln log'),
      120,
    );
    expect(find.text('Version 1.0.0  ·  Offline kiln log'), findsOneWidget);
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

    await tester.tap(find.text('+ new shelf'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).first, 'Stoneware');
    await tester.tap(find.text('save this shelf >'));
    await tester.pumpAndSettle();

    expect(find.text('Stoneware'), findsWidgets);

    await tester.tap(find.text('throw a pot >'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).first, 'Breakfast mug');
    await tester.tap(find.text('save this pot >'));
    await tester.pumpAndSettle();

    expect(find.text('Breakfast mug'), findsOneWidget);
    expect(find.text('No pots on the shelf yet.'), findsNothing);
  });
}
