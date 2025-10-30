import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../data/models/quick_action.dart'; // <-- model, nu repo
import 'image_card.dart';

class QuickActionsGrid extends StatelessWidget {
  final List<QuickAction> items;                  // <-- date din părinte
  final ValueChanged<QuickAction>? onTap;         // <-- acțiune din părinte (opțional)

  const QuickActionsGrid({
    super.key,
    required this.items,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) return const SizedBox.shrink();

    // primele 2 mari pe primul rând, restul (max 3) pe al doilea
    final row1 = items.take(2).toList();
    final row2 = items.length > 2
        ? items.sublist(2, items.length.clamp(2, 5)) // până la 5 total
        : <QuickAction>[];

    Widget buildTile(QuickAction qa) {
      final path = qa.icon.trim();
      final isSvg = path.toLowerCase().endsWith('.svg');

      final imageWidget = isSvg
          ? SvgPicture.asset(
        path,
        fit: BoxFit.scaleDown,
        width: double.infinity,
        height: double.infinity,
        colorFilter: const ColorFilter.mode(Color(0xFF1E293B), BlendMode.srcIn),
      )
          : Image.asset(path, fit: BoxFit.cover);

      return ImageCard(
        title: qa.label,
        image: imageWidget,
        onTap: () => onTap?.call(qa),
      );
    }

    return Column(
      children: [
        Row(
          children: [
            for (var i = 0; i < row1.length; i++) ...[
              Expanded(child: SizedBox(height: 127, child: buildTile(row1[i]))),
              if (i != row1.length - 1) const SizedBox(width: 10), // fără gap după ultimul
            ],
          ],
        ),
        if (row2.isNotEmpty) const SizedBox(height: 12),
        if (row2.isNotEmpty)
          Row(
            children: [
              for (var i = 0; i < row2.length; i++) ...[
                Expanded(child: SizedBox(height: 95, child: buildTile(row2[i]))),
                if (i != row2.length - 1) const SizedBox(width: 5), // fără gap după ultimul
              ],
            ],
          ),
      ],
    );
  }
}
