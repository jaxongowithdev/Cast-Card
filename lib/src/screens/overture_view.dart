import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../state/hall_controller.dart';
import '../widgets/hall_theme.dart';

class OvertureView extends ConsumerWidget {
  const OvertureView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: ColoredBox(
        color: HallPalette.wine,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(28, 8, 28, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () => ref.read(hallProvider.notifier).finishOverture(),
                    child: const Text(
                      'SKIP',
                      style: TextStyle(
                        color: HallPalette.blush,
                        fontSize: 13,
                        letterSpacing: 2.4,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const Spacer(flex: 5),
                const Text(
                  'I.',
                  style: TextStyle(
                    fontFamily: 'CormorantGaramond',
                    fontStyle: FontStyle.italic,
                    fontSize: 40,
                    color: HallPalette.gold,
                    height: 1,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Etude Hall',
                  style: TextStyle(
                    fontFamily: 'CormorantGaramond',
                    fontWeight: FontWeight.w500,
                    fontSize: 48,
                    color: HallPalette.cream,
                    height: 1,
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'A recital catalog for the week. One book per studio. Know which score sits in which stand before the concert.',
                  style: TextStyle(
                    fontSize: 17,
                    height: 1.45,
                    color: HallPalette.blush,
                  ),
                ),
                const Spacer(flex: 4),
                Row(
                  children: [
                    const Text(
                      'mv. 1',
                      style: TextStyle(fontSize: 15, color: HallPalette.mist),
                    ),
                    const Spacer(),
                    TextButton(
                      onPressed: () => ref.read(hallProvider.notifier).finishOverture(),
                      child: const Text(
                        'ATTACCA →',
                        style: TextStyle(
                          color: HallPalette.gold,
                          fontSize: 15,
                          letterSpacing: 1.6,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
