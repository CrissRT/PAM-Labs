import 'package:equatable/equatable.dart';

/// Eventi pentru HomeBloc
abstract class HomeEvent extends Equatable {
  const HomeEvent();
  
  @override
  List<Object?> get props => [];
}

/// Event pentru încărcarea datelor home
class LoadHomeData extends HomeEvent {
  const LoadHomeData();
}

/// Event pentru refresh-ul datelor
class RefreshHomeData extends HomeEvent {
  const RefreshHomeData();
}

/// Event pentru toggle favorite pe un specialist
class ToggleFavoriteSpecialist extends HomeEvent {
  final String specialistId;
  
  const ToggleFavoriteSpecialist(this.specialistId);
  
  @override
  List<Object?> get props => [specialistId];
}
