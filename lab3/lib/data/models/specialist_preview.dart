class SpecialistPreview {
  final String id;
  final String name;
  final String speciality;
  final double rating;
  final int fee;
  final String currency;
  final bool isFavorite;
  final String image;

  const SpecialistPreview({
    required this.id,
    required this.name,
    required this.speciality,
    required this.rating,
    required this.fee,
    required this.currency,
    required this.isFavorite,
    required this.image,
  });

  factory SpecialistPreview.fromJson(Map<String, dynamic> m) => SpecialistPreview(
    id: m['id'] as String,
    name: m['name'] as String,
    speciality: (m['speciality'] ?? m['title'] ?? '') as String,
    rating: (m['rating'] as num).toDouble(),
    fee: (m['fee'] as num?)?.toInt() ?? 0,
    currency: (m['currency'] as String?) ?? 'MDL',
    isFavorite: (m['isFavorite'] as bool?) ?? false,
    image: (m['image'] as String?) ?? '',
  );
}
