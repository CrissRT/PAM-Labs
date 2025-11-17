import 'package:equatable/equatable.dart';
import '../data/models/home_data.dart';
import '../data/models/specialist_preview.dart';

/// Stări pentru HomeBloc
abstract class HomeState extends Equatable {
  const HomeState();
  
  @override
  List<Object?> get props => [];
}

/// Stare inițială - datele nu au fost încă încărcate
class HomeInitial extends HomeState {
  const HomeInitial();
}

/// Stare de loading - datele se încarcă asincron
class HomeLoading extends HomeState {
  const HomeLoading();
}

/// Stare de succes - datele au fost încărcate cu succes
class HomeLoaded extends HomeState {
  final HomeData homeData;
  final List<SpecialistPreview> specialists;
  
  const HomeLoaded({
    required this.homeData,
    required this.specialists,
  });
  
  @override
  List<Object?> get props => [homeData, specialists];
  
  /// Creează o copie a stării cu specialists modificați
  HomeLoaded copyWith({
    HomeData? homeData,
    List<SpecialistPreview>? specialists,
  }) {
    return HomeLoaded(
      homeData: homeData ?? this.homeData,
      specialists: specialists ?? this.specialists,
    );
  }
}

/// Stare de eroare - a apărut o problemă la încărcarea datelor
class HomeError extends HomeState {
  final String message;
  
  const HomeError(this.message);
  
  @override
  List<Object?> get props => [message];
}
