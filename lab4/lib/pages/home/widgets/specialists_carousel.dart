import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../data/models/specialist_preview.dart';
import 'doctor_card.dart';

class SpecialistsCarousel extends StatelessWidget {
  final List<SpecialistPreview> items;
  final ValueChanged<SpecialistPreview>? onTap;
  final ValueChanged<SpecialistPreview>? onFavoriteTap; // Nou callback pentru favorite

  const SpecialistsCarousel({
    super.key,
    required this.items,
    this.onTap,
    this.onFavoriteTap, // Nou parametru
  });

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) return const SizedBox.shrink();

    return SizedBox(
      height: 250,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(width: 16),
        itemBuilder: (_, i) {
          final d = items[i];
          return InkWell(
            onTap: () {
              if (onTap != null) {
                onTap!(d);
              } else {
                context.push('/doctor/${d.id}', extra: d);
              }
            },
            child: SizedBox(
              width: 188,
              child: DoctorCard(
                imagePath: d.image,
                title: d.name,
                subtitle: d.speciality,
                fee: d.fee,
                currency: d.currency,
                isFavorite: d.isFavorite,
                onFavoriteTap: onFavoriteTap != null 
                  ? () => onFavoriteTap!(d) 
                  : null, // Pasăm callback-ul
              ),
            ),
          );
        },
      ),
    );
  }
}
