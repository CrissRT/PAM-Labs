import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../data/models/speciality.dart'; // <-- model, nu repo

class SpecialitiesStrip extends StatelessWidget {
  final List<Speciality> items;                 // <-- date din părinte
  final ValueChanged<Speciality>? onTap;        // <-- acțiune din părinte (opțional)

  const SpecialitiesStrip({
    super.key,
    required this.items,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return const SizedBox(height: 80);
    }

    const double gap = 16;

    return SizedBox(
      height: 90,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(width: gap),
        itemBuilder: (_, i) {
          final s = items[i];
          final path = s.icon.trim();
          final isSvg = path.toLowerCase().endsWith('.svg');

          return InkWell(
            onTap: onTap == null ? null : () => onTap!(s),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 54,
                    height: 54,
                    decoration: const BoxDecoration(
                      color: Color(0xFFD6F2F2),
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: isSvg
                          ? SvgPicture.asset(path, width: 28, height: 28, fit: BoxFit.contain)
                          : Image.asset(path, width: 28, height: 28, fit: BoxFit.contain),
                    ),
                  ),
                  const SizedBox(height: 9),
                  SizedBox(
                    width: 80, // mică limită ca să funcționeze corect ellipsis
                    child: Text(
                      s.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
