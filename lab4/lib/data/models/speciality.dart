class Speciality {
  final String id;
  final String name;
  final String icon;
  const Speciality({required this.id, required this.name, required this.icon});

  factory Speciality.fromJson(Map<String, dynamic> e) => Speciality(
    id: e['id'] as String,
    name: e['name'] as String,
    icon: (e['icon'] as String?) ?? '',
  );
}
