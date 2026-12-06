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

    expect(find.text('Cinder Walk'), findsOneWidget);
    expect(find.text('Start walking'), findsOneWidget);
    expect(find.text('SKIP'), findsOneWidget);

    await tester.tap(find.text('Start walking'));
    await tester.pumpAndSettle();

    expect(find.text('today’s loops'), findsOneWidget);
    expect(find.text('THE TRAILS'), findsOneWidget);
    expect(find.text('No loops on the map yet.'), findsOneWidget);
    expect(find.text('log a loop >'), findsOneWidget);
    expect(find.text('ON THE PATH'), findsOneWidget);
    expect(find.textContaining('before dusk'), findsOneWidget);

    await tester.tap(find.text('TRAILS'));
    await tester.pumpAndSettle();
    expect(find.text('No trails yet'), findsOneWidget);
    expect(
      find.text('Start a river path, a ridge loop, or the town streets.'),
      findsOneWidget,
    );

    await tester.tap(find.text('MARK'));
    await tester.pumpAndSettle();
    expect(find.text('Nothing marked'), findsOneWidget);

    await tester.tap(find.text('PACK'));
    await tester.pumpAndSettle();
    expect(find.text('The pack is empty'), findsOneWidget);

    await tester.tap(find.text('BASE'));
    await tester.pumpAndSettle();
    expect(find.text('Day sand'), findsOneWidget);
    expect(find.text('After dusk'), findsOneWidget);
    expect(find.text('Match the phone'), findsOneWidget);
    expect(find.text('Export walks'), findsOneWidget);
    expect(find.text('Restore walks'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Version 1.0.0  ·  Offline trail notebook'),
      120,
    );
    expect(find.text('Version 1.0.0  ·  Offline trail notebook'), findsOneWidget);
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

    await tester.tap(find.text('+ new trail'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).first, 'North lot');
    await tester.tap(find.text('save this trail >'));
    await tester.pumpAndSettle();

    expect(find.text('North lot'), findsWidgets);

    await tester.tap(find.text('log a loop >'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).first, 'Creek mile');
    await tester.tap(find.text('save this loop >'));
    await tester.pumpAndSettle();

    expect(find.text('Creek mile'), findsOneWidget);
    expect(find.text('No loops on the map yet.'), findsNothing);
  });
}
