import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:user_screen/src/models/hall_data.dart';
import 'package:user_screen/src/state/hall_controller.dart';
import 'package:user_screen/user_screen.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('capture parcel slip frames', (tester) async {
    await tester.runAsync(() async {
      final fontDir = '/Users/user/flutter/bin/cache/artifacts/material_fonts';
      final loader = FontLoader('Roboto');
      for (final name in ['Roboto-Regular.ttf', 'Roboto-Medium.ttf', 'Roboto-Bold.ttf']) {
        final bytes = File('$fontDir/$name').readAsBytesSync();
        loader.addFont(Future.value(ByteData.view(Uint8List.fromList(bytes).buffer)));
      }
      await loader.load();
      final iconFont = File(
        '/Users/user/flutter/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf',
      );
      final icons = FontLoader('MaterialIcons')
        ..addFont(Future.value(ByteData.view(iconFont.readAsBytesSync().buffer)));
      await icons.load();
    });

    SharedPreferences.setMockInitialValues({});
    tester.view.physicalSize = const Size(1290, 2796);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const RepaintBoundary(
        child: ProviderScope(child: UserScreen()),
      ),
    );
    await tester.pumpAndSettle();

    final dir = Directory('/tmp/parcel_frames');
    if (dir.existsSync()) dir.deleteSync(recursive: true);
    dir.createSync(recursive: true);
    var n = 0;

    Future<void> frame() async {
      await tester.runAsync(() async {
        final boundary = tester.renderObject<RenderRepaintBoundary>(
          find.byType(RepaintBoundary).first,
        );
        final image = await boundary.toImage(pixelRatio: 3);
        final data = await image.toByteData(format: ui.ImageByteFormat.png);
        final file = File('${dir.path}/frame_${n.toString().padLeft(3, '0')}.png');
        await file.writeAsBytes(data!.buffer.asUint8List());
        n++;
      });
    }

    for (var i = 0; i < 8; i++) {
      await frame();
    }

    await tester.tap(find.text('Cast on'));
    await tester.pumpAndSettle();

    final notes = ProviderScope.containerOf(
      tester.element(find.byType(UserScreen)),
    ).read(hallProvider.notifier);
    notes.addBook(const PracticeBook(
      id: '1',
      title: 'Winter scarf',
      kind: BookKind.studio,
      note: 'Grey wool',
    ));
    notes.addBook(const PracticeBook(
      id: '2',
      title: 'Cabin socks',
      kind: BookKind.recital,
      note: 'Weekend',
    ));
    notes.addPiece(const ScorePiece(
      id: 'a',
      bookId: '1',
      title: 'Rib row',
      composer: 'Woolly',
      movement: '4 mm',
      onProgramme: true,
      starred: true,
      inCue: true,
    ));
    notes.addPiece(const ScorePiece(
      id: 'b',
      bookId: '1',
      title: 'Heel flap',
      composer: 'Grey hank',
      movement: '3.5 mm',
      onProgramme: true,
      inCue: true,
      mark: PartMark.torn,
    ));
    notes.addPiece(const ScorePiece(
      id: 'c',
      bookId: '2',
      title: 'Collar',
      composer: 'Navy hank',
      movement: 'row 12',
      starred: true,
      mark: PartMark.restock,
    ));
    await tester.pumpAndSettle();

    for (var i = 0; i < 8; i++) {
      await frame();
    }
    await tester.tap(find.text('WORK'));
    await tester.pumpAndSettle();
    for (var i = 0; i < 6; i++) {
      await frame();
    }
    await tester.tap(find.text('ROW'));
    await tester.pumpAndSettle();
    for (var i = 0; i < 6; i++) {
      await frame();
    }
    await tester.tap(find.text('HOOK'));
    await tester.pumpAndSettle();
    for (var i = 0; i < 8; i++) {
      await frame();
    }
  });
}
