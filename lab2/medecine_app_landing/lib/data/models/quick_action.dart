class QuickAction {
  final String id;
  final String label;
  final String icon;
  const QuickAction({required this.id, required this.label, required this.icon});

  factory QuickAction.fromJson(Map<String, dynamic> e) => QuickAction(
    id: e['id'] as String,
    label: e['label'] as String,
    icon: e['icon'] as String,
  );
}