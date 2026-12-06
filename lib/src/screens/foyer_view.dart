import 'dart:convert';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../services/hall_share.dart';
import '../state/hall_controller.dart';
import '../widgets/hall_theme.dart';

class FoyerView extends ConsumerWidget {
  const FoyerView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final data = ref.watch(hallProvider);
    final type = HallType.of(context);
    final top = MediaQuery.paddingOf(context).top;
    final light = data?.light ?? 'phone';

    return ListView(
      padding: EdgeInsets.fromLTRB(22, top + 18, 22, 36),
      children: [
        Text('Hook', style: type.display(34)),
        const SizedBox(height: 22),
        Text('Loom Card', style: type.italic(34)),
        const SizedBox(height: 10),
        Text(
          'A private knitting list. Nothing leaves this phone.',
          style: type.body(16),
        ),
        const SectionLabel('LIGHT'),
        ChoiceRow(
          label: 'Day wool',
          selected: light == 'ivory',
          onTap: () => ref.read(hallProvider.notifier).setLight('ivory'),
        ),
        ChoiceRow(
          label: 'Lamp light',
          selected: light == 'concert',
          onTap: () => ref.read(hallProvider.notifier).setLight('concert'),
        ),
        ChoiceRow(
          label: 'Match the phone',
          selected: light == 'phone',
          onTap: () => ref.read(hallProvider.notifier).setLight('phone'),
        ),
        const SectionLabel('CARDS'),
        _CatalogRow(
          label: 'Export cards',
          trailing: 'JSON >',
          onTap: () => _export(context, ref),
        ),
        _CatalogRow(
          label: 'Restore cards',
          trailing: '< FILE',
          onTap: () => _restore(context, ref),
        ),
        const SectionLabel('ABOUT'),
        Text('Version 1.0.0  ·  Offline knitting list', style: type.body(16)),
        const SizedBox(height: 6),
        Text('No account. No tracking. Local only.', style: type.body(16)),
      ],
    );
  }

  Future<void> _export(BuildContext context, WidgetRef ref) async {
    try {
      final json = ref.read(hallProvider.notifier).exportCatalog();
      await shareHallJson(json);
    } catch (_) {
      if (!context.mounted) return;
      _note(context, 'Could not export the cards.');
    }
  }

  Future<void> _restore(BuildContext context, WidgetRef ref) async {
    try {
      final picked = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: const ['json'],
        withData: true,
      );
      final bytes = picked?.files.single.bytes;
      if (bytes == null || !context.mounted) return;
      final ok = await confirmHall(
        context,
        title: 'Restore cards',
        message: 'This replaces every work and project on this phone.',
        confirm: 'Restore',
      );
      if (!ok || !context.mounted) return;
      ref.read(hallProvider.notifier).restoreCatalog(utf8.decode(bytes));
      _note(context, 'The cards are restored.');
    } on FormatException {
      if (!context.mounted) return;
      _note(context, 'That file is not a Loom Card basket.');
    } catch (_) {
      if (!context.mounted) return;
      _note(context, 'Could not restore the cards.');
    }
  }

  void _note(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }
}

class _CatalogRow extends StatelessWidget {
  const _CatalogRow({
    required this.label,
    required this.trailing,
    required this.onTap,
  });

  final String label;
  final String trailing;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final type = HallType.of(context);
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Row(
          children: [
            Expanded(child: Text(label, style: type.body(18))),
            Text(
              trailing,
              style: type.body(13, color: type.muted, weight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}
