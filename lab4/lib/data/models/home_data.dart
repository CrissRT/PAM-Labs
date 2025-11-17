import 'quick_action.dart';
import 'speciality.dart';
import 'specialist_preview.dart';

class HomeData {
  final List<QuickAction> quickActions;
  final List<Speciality> specialities;
  final List<SpecialistPreview> specialists;

  const HomeData({
    required this.quickActions,
    required this.specialities,
    required this.specialists,
  });

  factory HomeData.fromJson(Map<String, dynamic> json) => HomeData(
    quickActions: (json['quickActions'] as List)
        .map((e) => QuickAction.fromJson(e as Map<String, dynamic>))
        .toList(),
    specialities: (json['specialities'] as List)
        .map((e) => Speciality.fromJson(e as Map<String, dynamic>))
        .toList(),
    specialists: (json['specialists'] as List)
        .map((e) => SpecialistPreview.fromJson(e as Map<String, dynamic>))
        .toList(),
  );
}
