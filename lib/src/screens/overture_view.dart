import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../state/hall_controller.dart';
import '../widgets/hall_theme.dart';

class OvertureView extends ConsumerWidget {
  const OvertureView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final type = HallType.of(context);
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: HallPalette.ivory,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(28, 8, 28, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () => ref.read(hallProvider.notifier).finishOverture(),
                    child: Text(
                      'SKIP',
                      style: type.body(13, color: type.muted, weight: FontWeight.w700),
                    ),
                  ),
                ),
                const Spacer(flex: 3),
                const HallClef(height: 110),
                const SizedBox(height: 22),
                Text('Loom Card', style: type.display(48), textAlign: TextAlign.center),
                const SizedBox(height: 12),
                Text(
                  'A knitting list for the week. One work per basket. Know which row is still on the needles before the evening.',
                  textAlign: TextAlign.center,
                  style: type.body(17, color: type.muted),
                ),
                const Spacer(flex: 4),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: HallPalette.wine,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
                    ),
                    onPressed: () => ref.read(hallProvider.notifier).finishOverture(),
                    child: const Text(
                      'Cast on',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
