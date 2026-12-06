import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:user_screen/user_screen.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('overture opens the hall, books, and foyer', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const ProviderScope(child: UserScreen()));
    await tester.pumpAndSettle();

    expect(find.text('Etude Hall'), findsOneWidget);
    expect(find.text('ATTACCA →'), findsOneWidget);
    expect(find.text('SKIP'), findsOneWidget);

    await tester.tap(find.text('ATTACCA →'));
    await tester.pumpAndSettle();

    expect(find.text('this week’s programme'), findsOneWidget);
    expect(find.text('THE BOOKS'), findsOneWidget);
    expect(find.text('No books on the stand yet.'), findsOneWidget);
    expect(find.text('file a piece →'), findsOneWidget);
    expect(find.text('A TEMPO'), findsOneWidget);
    expect(find.textContaining('Saturday’s recital'), findsOneWidget);

    await tester.tap(find.text('BOOKS'));
    await tester.pumpAndSettle();
    expect(find.text('No books staged'), findsOneWidget);
    expect(
      find.text('Start a studio stand, a recital folder, or the jazz fakebook.'),
      findsOneWidget,
    );

    await tester.tap(find.text('STAR'));
    await tester.pumpAndSettle();
    expect(find.text('Nothing starred'), findsOneWidget);

    await tester.tap(find.text('CUE'));
    await tester.pumpAndSettle();
    expect(find.text('No cues set'), findsOneWidget);

    await tester.tap(find.text('FOYER'));
    await tester.pumpAndSettle();
    expect(find.text('Daylight ivory'), findsOneWidget);
    expect(find.text('After the concert'), findsOneWidget);
    expect(find.text('Match the phone'), findsOneWidget);
    expect(find.text('Export hall'), findsOneWidget);
    expect(find.text('Restore hall'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Version 1.0.0  ·  Offline music inventory'),
      120,
    );
    expect(find.text('Version 1.0.0  ·  Offline music inventory'), findsOneWidget);
    expect(find.text('No account. No tracking. Local only.'), findsOneWidget);
  });

  testWidgets('a staged book can hold a piece on the programme', (tester) async {
    tester.view.physicalSize = const Size(430, 2600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const ProviderScope(child: UserScreen()));
    await tester.pumpAndSettle();
    await tester.tap(find.text('SKIP'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('+ new book'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).first, 'Studio Czerny');
    await tester.tap(find.text('stage this book →'));
    await tester.pumpAndSettle();

    expect(find.text('Studio Czerny'), findsWidgets);

    await tester.tap(find.text('file a piece →'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).first, 'Op. 10 No. 1');
    await tester.tap(find.text('file this piece →'));
    await tester.pumpAndSettle();

    expect(find.text('Op. 10 No. 1'), findsOneWidget);
    expect(find.text('No books on the stand yet.'), findsNothing);
  });
}
