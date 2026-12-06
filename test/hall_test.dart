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

    expect(find.text('Parcel Slip'), findsOneWidget);
    expect(find.text('Open the desk'), findsOneWidget);
    expect(find.text('SKIP'), findsOneWidget);

    await tester.tap(find.text('Open the desk'));
    await tester.pumpAndSettle();

    expect(find.text('today’s handoffs'), findsOneWidget);
    expect(find.text('THE BINS'), findsOneWidget);
    expect(find.text('No slips on the desk yet.'), findsOneWidget);
    expect(find.text('log a slip >'), findsOneWidget);
    expect(find.text('WAITING'), findsOneWidget);
    expect(find.textContaining('lobby closes'), findsOneWidget);

    await tester.tap(find.text('SLIPS'));
    await tester.pumpAndSettle();
    expect(find.text('No bins yet'), findsOneWidget);
    expect(
      find.text('Start a lobby bin, the front desk, or the mail room.'),
      findsOneWidget,
    );

    await tester.tap(find.text('HOLD'));
    await tester.pumpAndSettle();
    expect(find.text('Nothing held'), findsOneWidget);

    await tester.tap(find.text('LINE'));
    await tester.pumpAndSettle();
    expect(find.text('The line is clear'), findsOneWidget);

    await tester.tap(find.text('GATE'));
    await tester.pumpAndSettle();
    expect(find.text('Day paper'), findsOneWidget);
    expect(find.text('Night desk'), findsOneWidget);
    expect(find.text('Match the phone'), findsOneWidget);
    expect(find.text('Export desk'), findsOneWidget);
    expect(find.text('Restore desk'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Version 1.0.0  ·  Offline parcel desk'),
      120,
    );
    expect(find.text('Version 1.0.0  ·  Offline parcel desk'), findsOneWidget);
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

    await tester.tap(find.text('+ new bin'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).first, 'Glass doors');
    await tester.tap(find.text('save this bin >'));
    await tester.pumpAndSettle();

    expect(find.text('Glass doors'), findsWidgets);

    await tester.tap(find.text('log a slip >'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).first, 'Lane 4 box');
    await tester.tap(find.text('save this slip >'));
    await tester.pumpAndSettle();

    expect(find.text('Lane 4 box'), findsOneWidget);
    expect(find.text('No slips on the desk yet.'), findsNothing);
  });
}
