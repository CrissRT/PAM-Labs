import 'package:equatable/equatable.dart';

/// Domain Entity - Category
/// Reprezintă o categorie în domeniul aplicației
class Category extends Equatable {
  final String id;
  final String name;

  const Category({
    required this.id,
    required this.name,
  });

  @override
  List<Object?> get props => [id, name];
}
