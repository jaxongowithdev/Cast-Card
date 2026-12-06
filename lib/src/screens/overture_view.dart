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
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: HallPalette.ink,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(28, 8, 28, 24),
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
                        color: HallPalette.mist,
                        fontSize: 13,
                        letterSpacing: 1.6,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
                const Spacer(flex: 4),
                const HallClef(height: 88),
                const SizedBox(height: 28),
                Text('Parcel Slip', style: type.display(44, color: Colors.white)),
                const SizedBox(height: 14),
                Text(
                  'A front-desk log for boxes and mailers. One bin per door. Know which slip is still waiting before the lobby closes.',
                  style: type.body(17, color: Colors.white),
                ),
                const Spacer(flex: 5),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: HallPalette.gold,
                      foregroundColor: HallPalette.ink,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    onPressed: () => ref.read(hallProvider.notifier).finishOverture(),
                    child: const Text(
                      'Open the desk',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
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
