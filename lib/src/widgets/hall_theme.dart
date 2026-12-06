import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../models/hall_data.dart';

class HallPalette {
  static const ivory = Color(0xFFF3EBDD);
  static const ink = Color(0xFF2A2118);
  static const muted = Color(0xFF6E6256);
  static const line = Color(0xFFE4D8C8);
  static const wine = Color(0xFFE85D04);
  static const gold = Color(0xFF3D6B4F);
  static const key = Color(0xFFF6F1E8);
  static const stage = Color(0xFF2A2118);
  static const cream = Color(0xFFFFFBF6);
  static const blush = Color(0xFF8A7564);
  static const mist = Color(0xFFB7A898);

  static const night = Color(0xFF1C1612);
  static const nightInk = Color(0xFFF6F1E8);
  static const nightMuted = Color(0xFFC4B5A6);
  static const nightLine = Color(0xFF3A3028);
  static const nightWine = Color(0xFFFFB080);
}

class HallType {
  const HallType(this.dark);

  final bool dark;

  static HallType of(BuildContext context) {
    return HallType(Theme.of(context).brightness == Brightness.dark);
  }

  Color get paper => dark ? HallPalette.night : HallPalette.ivory;
  Color get ink => dark ? HallPalette.nightInk : HallPalette.ink;
  Color get muted => dark ? HallPalette.nightMuted : HallPalette.muted;
  Color get line => dark ? HallPalette.nightLine : HallPalette.line;
  Color get wine => dark ? HallPalette.nightWine : HallPalette.wine;

  TextStyle display(double size, {Color? color, FontWeight weight = FontWeight.w700}) {
    return TextStyle(
      fontSize: size,
      fontWeight: weight,
      letterSpacing: -0.4,
      color: color ?? ink,
      height: 1.08,
    );
  }

  TextStyle italic(double size, {Color? color, FontWeight weight = FontWeight.w700}) {
    return TextStyle(
      fontSize: size,
      fontWeight: weight,
      letterSpacing: -0.2,
      color: color ?? ink,
      height: 1.2,
    );
  }

  TextStyle body(double size, {Color? color, FontWeight weight = FontWeight.w400}) {
    return TextStyle(
      fontSize: size,
      fontWeight: weight,
      color: color ?? ink,
      height: 1.35,
    );
  }

  TextStyle kicker() {
    return TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.w700,
      letterSpacing: 1.4,
      color: HallPalette.gold,
      height: 1.2,
    );
  }

  TextStyle action() {
    return TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w700,
      letterSpacing: 0.4,
      color: wine,
    );
  }
}

class StaffPainter extends CustomPainter {
  StaffPainter(this.type);

  final HallType type;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Offset.zero & size, Paint()..color = type.paper);
    final paint = Paint()
      ..color = type.line
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4;
    for (var i = 0; i < 9; i++) {
      final y0 = 70.0 + i * 96;
      final path = Path()
        ..moveTo(0, y0)
        ..quadraticBezierTo(size.width * 0.32, y0 - 26, size.width * 0.58, y0 + 8)
        ..quadraticBezierTo(size.width * 0.82, y0 + 34, size.width, y0 + 4);
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(StaffPainter oldDelegate) => oldDelegate.type.dark != type.dark;
}

class StaffScaffold extends StatelessWidget {
  const StaffScaffold({
    super.key,
    required this.body,
    this.bottom,
    this.floating,
  });

  final Widget body;
  final Widget? bottom;
  final Widget? floating;

  @override
  Widget build(BuildContext context) {
    final type = HallType.of(context);
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      backgroundColor: type.paper,
      floatingActionButton: floating,
      bottomNavigationBar: bottom,
      body: AnnotatedRegion<SystemUiOverlayStyle>(
        value: dark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark,
        child: Stack(
          children: [
            Positioned.fill(child: CustomPaint(painter: StaffPainter(type))),
            body,
          ],
        ),
      ),
    );
  }
}

class PianoBar extends StatelessWidget {
  const PianoBar({super.key, required this.index, required this.onSelect});

  final int index;
  final ValueChanged<int> onSelect;

  static const labels = ['PATH', 'TRAILS', 'MARK', 'PACK', 'BASE'];
  static const icons = [
    Icons.hiking,
    Icons.terrain,
    Icons.bookmark_border,
    Icons.backpack_outlined,
    Icons.cottage_outlined,
  ];

  @override
  Widget build(BuildContext context) {
    final bottom = MediaQuery.paddingOf(context).bottom;
    return ColoredBox(
      color: HallPalette.stage,
      child: Padding(
        padding: EdgeInsets.fromLTRB(8, 8, 8, 8 + bottom),
        child: Row(
          children: [
            for (var i = 0; i < labels.length; i++)
              Expanded(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => onSelect(i),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    decoration: BoxDecoration(
                      color: i == index ? HallPalette.wine : Colors.transparent,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          icons[i],
                          size: 20,
                          color: i == index ? Colors.white : HallPalette.key,
                        ),
                        const SizedBox(height: 3),
                        Text(
                          labels[i],
                          style: TextStyle(
                            fontSize: 10,
                            letterSpacing: 0.6,
                            fontWeight: FontWeight.w700,
                            color: i == index ? Colors.white : HallPalette.key,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class HallClef extends StatelessWidget {
  const HallClef({super.key, this.height = 72});

  final double height;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(height * 0.72, height),
      painter: const _JarPainter(),
    );
  }
}

class _JarPainter extends CustomPainter {
  const _JarPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final peak = Path()
      ..moveTo(size.width * 0.06, size.height * 0.78)
      ..lineTo(size.width * 0.40, size.height * 0.22)
      ..lineTo(size.width * 0.58, size.height * 0.46)
      ..lineTo(size.width * 0.82, size.height * 0.16)
      ..lineTo(size.width * 0.94, size.height * 0.78)
      ..close();
    canvas.drawPath(peak, Paint()..color = HallPalette.wine);
    final snow = Path()
      ..moveTo(size.width * 0.30, size.height * 0.40)
      ..lineTo(size.width * 0.40, size.height * 0.22)
      ..lineTo(size.width * 0.48, size.height * 0.36)
      ..close();
    canvas.drawPath(snow, Paint()..color = HallPalette.cream);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class SectionLabel extends StatelessWidget {
  const SectionLabel(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 26, bottom: 8),
      child: Text(text, style: HallType.of(context).kicker()),
    );
  }
}

class ScriptLink extends StatelessWidget {
  const ScriptLink(this.text, {super.key, required this.onTap});

  final String text;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final type = HallType.of(context);
    return Align(
      alignment: Alignment.centerLeft,
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Text(text, style: type.italic(22, color: type.wine)),
        ),
      ),
    );
  }
}

class CenterAction extends StatelessWidget {
  const CenterAction(this.text, {super.key, required this.onTap});

  final String text;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 18),
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: Center(child: Text(text, style: HallType.of(context).action())),
      ),
    );
  }
}

class MarkDot extends StatelessWidget {
  const MarkDot({super.key, required this.selected, required this.color});

  final bool selected;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 15,
      height: 15,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: color, width: 1.4),
        color: selected ? color : Colors.transparent,
      ),
    );
  }
}

class ChoiceRow extends StatelessWidget {
  const ChoiceRow({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
    this.trailing,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final String? trailing;

  @override
  Widget build(BuildContext context) {
    final type = HallType.of(context);
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14),
        child: Row(
          children: [
            MarkDot(selected: selected, color: type.wine),
            const SizedBox(width: 16),
            Expanded(child: Text(label, style: type.body(18))),
            if (trailing != null)
              Text(
                trailing!,
                style: type.body(13, color: type.muted, weight: FontWeight.w600),
              ),
          ],
        ),
      ),
    );
  }
}

String pieceCaption(ScorePiece piece, PracticeBook? book) {
  final bits = <String>[
    if (piece.composer.trim().isNotEmpty) piece.composer.trim(),
    if (piece.movement.trim().isNotEmpty) piece.movement.trim(),
    if (book != null) book.title,
  ];
  return bits.join(' · ');
}

String roman(int number) {
  const values = [
    '',
    'I',
    'II',
    'III',
    'IV',
    'V',
    'VI',
    'VII',
    'VIII',
    'IX',
    'X',
    'XI',
    'XII',
    'XIII',
    'XIV',
    'XV',
    'XVI',
    'XVII',
    'XVIII',
    'XIX',
    'XX',
  ];
  if (number >= 1 && number < values.length) return values[number];
  return '$number';
}

class PieceTile extends StatelessWidget {
  const PieceTile({
    super.key,
    required this.piece,
    required this.caption,
    required this.onTap,
    this.leading,
  });

  final ScorePiece piece;
  final String caption;
  final VoidCallback onTap;
  final String? leading;

  @override
  Widget build(BuildContext context) {
    final type = HallType.of(context);
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (leading != null) ...[
              SizedBox(
                width: 36,
                child: Text(leading!, style: type.italic(20, color: type.wine)),
              ),
            ],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(piece.title, style: type.display(22)),
                  if (caption.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 2),
                      child: Text(caption, style: type.body(14, color: type.muted)),
                    ),
                ],
              ),
            ),
            if (piece.starred)
              Padding(
                padding: const EdgeInsets.only(left: 8, top: 4),
                child: Icon(Icons.star, size: 16, color: type.wine),
              ),
          ],
        ),
      ),
    );
  }
}

class EmptyStand extends StatelessWidget {
  const EmptyStand({super.key, required this.title, required this.message});

  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    final type = HallType.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 28),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const HallClef(height: 78),
          const SizedBox(height: 22),
          Text(title, textAlign: TextAlign.center, style: type.display(32)),
          const SizedBox(height: 10),
          Text(
            message,
            textAlign: TextAlign.center,
            style: type.body(16, color: type.ink),
          ),
        ],
      ),
    );
  }
}

class HallField extends StatelessWidget {
  const HallField({
    super.key,
    required this.controller,
    required this.hint,
    this.minLines = 1,
    this.maxLines = 1,
  });

  final TextEditingController controller;
  final String hint;
  final int minLines;
  final int maxLines;

  @override
  Widget build(BuildContext context) {
    final type = HallType.of(context);
    return TextField(
      controller: controller,
      minLines: minLines,
      maxLines: maxLines,
      style: type.display(24),
      cursorColor: type.wine,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: type.italic(24, color: type.muted),
        border: InputBorder.none,
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(vertical: 8),
      ),
    );
  }
}

Future<bool> confirmHall(
  BuildContext context, {
  required String title,
  required String message,
  required String confirm,
}) async {
  final type = HallType.of(context);
  final answer = await showDialog<bool>(
    context: context,
    builder: (context) {
      return AlertDialog(
        backgroundColor: type.paper,
        title: Text(title, style: type.display(26)),
        content: Text(message, style: type.body(16)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text('Leave it', style: type.body(16, color: type.muted)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(confirm, style: type.body(16, color: type.wine, weight: FontWeight.w700)),
          ),
        ],
      );
    },
  );
  return answer ?? false;
}
