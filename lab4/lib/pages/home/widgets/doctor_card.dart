import 'package:flutter/material.dart';

class DoctorCard extends StatelessWidget {
  final String imagePath;
  final String title;
  final String subtitle;
  final int fee;
  final String currency;
  final bool isFavorite;
  final VoidCallback? onFavoriteTap; // Nou callback

  const DoctorCard({
    super.key,
    required this.imagePath,
    required this.title,
    required this.subtitle,
    required this.fee,
    required this.currency,
    this.isFavorite = false,
    this.onFavoriteTap, // Nou parametru
  });

  @override
  Widget build(BuildContext context) {
    final isNetwork = imagePath.startsWith('http');

    return Container(
      width: 188,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE2E8F0), width: 1),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF000000).withOpacity(.04),
            blurRadius: 10,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(18)),
                child: AspectRatio(
                  aspectRatio: 4 / 3.2,
                  child: isNetwork
                      ? Image.network(imagePath, fit: BoxFit.cover)
                      : Image.asset(imagePath, fit: BoxFit.cover),
                ),
              ),
              Positioned(
                top: 12,
                left: 12,
                child: GestureDetector(
                  onTap: onFavoriteTap, // Adăugăm funcționalitate
                  child: DecoratedBox(
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(6),
                      child: Icon(
                        isFavorite ? Icons.favorite : Icons.favorite_border,
                        size: 20,
                        color: isFavorite ? Colors.red : Colors.black54,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),

          Padding(
            padding: const EdgeInsets.fromLTRB(12, 8, 0, 0),
            child: Text(
              subtitle,
              style: const TextStyle(color: Colors.black45, fontSize: 12),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 2, 0, 0),
            child: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 12),
            ),
          ),

          const Padding(
            padding:  EdgeInsets.fromLTRB(12, 8, 12, 0),
            child: Divider(height: 1),
          ),

          Padding(
            padding: const EdgeInsets.fromLTRB(12, 11, 0, 0),
            child: Text(
              '$currency$fee',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }
}
