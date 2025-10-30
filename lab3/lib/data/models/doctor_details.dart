class TimingEntry {
  final String day;
  final String hours;
  const TimingEntry({required this.day, required this.hours});

  factory TimingEntry.fromJson(Map<String, dynamic> j) =>
      TimingEntry(day: j['day'].toString(), hours: j['hours'].toString());
}

class LocationEntry {
  final String title;
  final String subtitle;
  const LocationEntry({required this.title, required this.subtitle});

  factory LocationEntry.fromJson(Map<String, dynamic> j) =>
      LocationEntry(title: j['title'].toString(), subtitle: j['subtitle'].toString());
}

class DoctorDetails {
  final String id;
  final String name;
  final String speciality;
  final String degree;
  final double rating;
  final int yearsOfWork;
  final int patients;
  final int fee;
  final String currency;
  final List<String> tabs;
  final List<String> timeFilters;
  final Map<String, List<String>> timeSlots;
  final List<TimingEntry> timing;
  final List<LocationEntry> locations;
  final Map<String, dynamic> hospital; // poți tipiza și asta ulterior
  final String avatar;

  const DoctorDetails({
    required this.id,
    required this.name,
    required this.speciality,
    required this.degree,
    required this.rating,
    required this.yearsOfWork,
    required this.patients,
    required this.fee,
    required this.currency,
    required this.tabs,
    required this.timeFilters,
    required this.timeSlots,
    required this.timing,
    required this.locations,
    required this.hospital,
    required this.avatar,
  });

  factory DoctorDetails.fromJson(Map<String, dynamic> j) => DoctorDetails(
    id: j['id'] as String,
    name: j['name'] as String,
    speciality: j['speciality'] as String,
    degree: j['degree'] as String,
    rating: (j['rating'] as num).toDouble(),
    yearsOfWork: (j['yearsOfWork'] as num).toInt(),
    patients: (j['patients'] as num).toInt(),
    fee: (j['fee'] as num).toInt(),
    currency: j['currency'] as String,
    tabs: (j['tabs'] as List).cast<String>(),
    timeFilters: (j['timeFilters'] as List).cast<String>(),
    timeSlots: (j['timeSlots'] as Map).map(
          (k, v) => MapEntry(k.toString(), (v as List).cast<String>()),
    ),
    timing: (j['timing'] as List)
        .map((e) => TimingEntry.fromJson(e as Map<String, dynamic>))
        .toList(),
    locations: (j['locations'] as List)
        .map((e) => LocationEntry.fromJson(e as Map<String, dynamic>))
        .toList(),
    hospital: j['hospital'] as Map<String, dynamic>,
    avatar: j['avatar'] as String,
  );
}
