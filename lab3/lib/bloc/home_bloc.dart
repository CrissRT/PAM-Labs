import 'package:flutter_bloc/flutter_bloc.dart';
import 'home_event.dart';
import 'home_state.dart';
import '../data/repos/home_repository.dart';
import '../data/models/specialist_preview.dart';

/// BLoC pentru gestionarea stării paginii Home
/// Demonstrează:
/// - State Management cu BLoC pattern
/// - Programare asincronă (async/await)
/// - Încărcarea datelor din JSON
class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final HomeRepository repository;
  
  HomeBloc({required this.repository}) : super(const HomeInitial()) {
    // Înregistrăm handler-ele pentru fiecare tip de event
    on<LoadHomeData>(_onLoadHomeData);
    on<RefreshHomeData>(_onRefreshHomeData);
    on<ToggleFavoriteSpecialist>(_onToggleFavorite);
  }
  
  /// Handler pentru încărcarea inițială a datelor
  /// Demonstrează programarea asincronă
  Future<void> _onLoadHomeData(
    LoadHomeData event,
    Emitter<HomeState> emit,
  ) async {
    emit(const HomeLoading());
    
    try {
      // Încărcare asincronă a datelor din JSON
      final homeData = await repository.loadHomeData();
      
      emit(HomeLoaded(
        homeData: homeData,
        specialists: homeData.specialists,
      ));
    } catch (e) {
      emit(HomeError('Eroare la încărcarea datelor: ${e.toString()}'));
    }
  }
  
  /// Handler pentru refresh-ul datelor
  Future<void> _onRefreshHomeData(
    RefreshHomeData event,
    Emitter<HomeState> emit,
  ) async {
    // Păstrăm datele curente în timpul refresh-ului
    final currentState = state;
    
    try {
      // Re-încărcăm datele asincron
      final homeData = await repository.loadHomeData();
      
      emit(HomeLoaded(
        homeData: homeData,
        specialists: homeData.specialists,
      ));
    } catch (e) {
      // Dacă avem deja date, le păstrăm
      if (currentState is HomeLoaded) {
        emit(currentState);
      } else {
        emit(HomeError('Eroare la refresh: ${e.toString()}'));
      }
    }
  }
  
  /// Handler pentru toggle favorite
  /// Demonstrează manipularea stării imutabile
  void _onToggleFavorite(
    ToggleFavoriteSpecialist event,
    Emitter<HomeState> emit,
  ) {
    if (state is HomeLoaded) {
      final currentState = state as HomeLoaded;
      
      // Creăm o listă nouă de specialists cu statusul favorite modificat
      final updatedSpecialists = currentState.specialists.map((specialist) {
        if (specialist.id == event.specialistId) {
          // Creăm un specialist nou cu favorite inversat
          return SpecialistPreview(
            id: specialist.id,
            name: specialist.name,
            speciality: specialist.speciality,
            rating: specialist.rating,
            fee: specialist.fee,
            currency: specialist.currency,
            isFavorite: !specialist.isFavorite,
            image: specialist.image,
          );
        }
        return specialist;
      }).toList();
      
      // Emitem noua stare
      emit(currentState.copyWith(specialists: updatedSpecialists));
    }
  }
}
