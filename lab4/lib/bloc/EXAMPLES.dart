/// Exemplu de utilizare a BLoC Pattern în aplicație
/// 
/// Acest fișier demonstrează cum să utilizezi HomeBloc pentru
/// state management și programare asincronă

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/home_bloc.dart';
import '../bloc/home_event.dart';
import '../bloc/home_state.dart';

/// ============================================================================
/// EXEMPLU 1: Citirea stării curente cu BlocBuilder
/// ============================================================================
class ExampleBlocBuilder extends StatelessWidget {
  const ExampleBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeBloc, HomeState>(
      // Builder-ul este apelat de fiecare dată când starea se schimbă
      builder: (context, state) {
        // Verificăm tipul stării și renderăm UI-ul corespunzător
        
        if (state is HomeLoading) {
          // Datele se încarcă asincron
          return const Center(
            child: CircularProgressIndicator(),
          );
        }
        
        if (state is HomeError) {
          // A apărut o eroare la încărcarea datelor
          return Center(
            child: Text('Eroare: ${state.message}'),
          );
        }
        
        if (state is HomeLoaded) {
          // Datele au fost încărcate cu succes
          final data = state.homeData;
          return Text('Loaded ${data.specialists.length} specialists');
        }
        
        return const SizedBox.shrink();
      },
    );
  }
}

/// ============================================================================
/// EXEMPLU 2: Trimiterea de evenimente către BLoC
/// ============================================================================
class ExampleDispatchEvents extends StatelessWidget {
  const ExampleDispatchEvents({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Buton pentru încărcarea datelor
        ElevatedButton(
          onPressed: () {
            // Trimitem un event către BLoC
            // BLoC va procesa acest event asincron și va emite o nouă stare
            context.read<HomeBloc>().add(const LoadHomeData());
          },
          child: const Text('Încarcă Date'),
        ),
        
        // Buton pentru refresh
        ElevatedButton(
          onPressed: () {
            context.read<HomeBloc>().add(const RefreshHomeData());
          },
          child: const Text('Refresh'),
        ),
        
        // Buton pentru toggle favorite
        ElevatedButton(
          onPressed: () {
            context.read<HomeBloc>().add(
              const ToggleFavoriteSpecialist('d1'),
            );
          },
          child: const Text('Toggle Favorite'),
        ),
      ],
    );
  }
}

/// ============================================================================
/// EXEMPLU 3: Ascultarea stării cu BlocListener (pentru side effects)
/// ============================================================================
class ExampleBlocListener extends StatelessWidget {
  const ExampleBlocListener({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<HomeBloc, HomeState>(
      // Listener este apelat pentru fiecare schimbare de stare
      // Folosit pentru side effects (navigation, snackbars, etc.)
      listener: (context, state) {
        if (state is HomeError) {
          // Afișăm un snackbar la eroare
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Eroare: ${state.message}'),
              backgroundColor: Colors.red,
            ),
          );
        }
        
        if (state is HomeLoaded) {
          // Opțional: afișăm un mesaj de succes
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Datele au fost încărcate!'),
              backgroundColor: Colors.green,
              duration: Duration(seconds: 1),
            ),
          );
        }
      },
      child: const ExampleBlocBuilder(),
    );
  }
}

/// ============================================================================
/// EXEMPLU 4: Combinare BlocBuilder + BlocListener cu BlocConsumer
/// ============================================================================
class ExampleBlocConsumer extends StatelessWidget {
  const ExampleBlocConsumer({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<HomeBloc, HomeState>(
      // Listener pentru side effects
      listener: (context, state) {
        if (state is HomeError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Eroare: ${state.message}')),
          );
        }
      },
      
      // Builder pentru UI
      builder: (context, state) {
        if (state is HomeLoading) {
          return const CircularProgressIndicator();
        }
        
        if (state is HomeLoaded) {
          return ListView.builder(
            itemCount: state.specialists.length,
            itemBuilder: (context, index) {
              final specialist = state.specialists[index];
              return ListTile(
                title: Text(specialist.name),
                subtitle: Text(specialist.speciality),
                trailing: IconButton(
                  icon: Icon(
                    specialist.isFavorite ? Icons.favorite : Icons.favorite_border,
                    color: specialist.isFavorite ? Colors.red : null,
                  ),
                  onPressed: () {
                    // Toggle favorite
                    context.read<HomeBloc>().add(
                      ToggleFavoriteSpecialist(specialist.id),
                    );
                  },
                ),
              );
            },
          );
        }
        
        return const Text('Inițializare...');
      },
    );
  }
}

/// ============================================================================
/// EXEMPLU 5: Pull-to-Refresh cu BLoC
/// ============================================================================
class ExampleRefreshIndicator extends StatelessWidget {
  const ExampleRefreshIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeBloc, HomeState>(
      builder: (context, state) {
        if (state is HomeLoaded) {
          return RefreshIndicator(
            // Funcție asincronă apelată când utilizatorul face swipe down
            onRefresh: () async {
              // Trimitem event de refresh
              context.read<HomeBloc>().add(const RefreshHomeData());
              
              // Așteptăm un pic pentru feedback vizual
              await Future.delayed(const Duration(milliseconds: 500));
            },
            child: ListView(
              children: [
                Text('Specialists: ${state.specialists.length}'),
                // ... rest of content
              ],
            ),
          );
        }
        
        return const Center(child: CircularProgressIndicator());
      },
    );
  }
}

/// ============================================================================
/// CONCEPTE IMPORTANTE
/// ============================================================================

/// 1. PROGRAMARE ASINCRONĂ
/// ------------------------
/// - Repository folosește async/await pentru încărcarea datelor
/// - Future.delayed simulează întârzierea de rețea
/// - BLoC procesează event-urile asincron
/// 
/// Exemplu în repository:
/// ```dart
/// Future<HomeData> loadHomeData() async {
///   await Future.delayed(const Duration(seconds: 1)); // simulare întârziere
///   final jsonString = await rootBundle.loadString('assets/data/home.json');
///   return HomeData.fromJson(json.decode(jsonString));
/// }
/// ```

/// 2. STATE MANAGEMENT CU BLoC
/// ----------------------------
/// - Eventi: Acțiuni care trigger-uiesc schimbări (LoadHomeData, RefreshHomeData)
/// - Stări: Reprezentări imutabile ale UI-ului (Loading, Loaded, Error)
/// - BLoC: Business Logic Component - procesează eventi și emite stări
/// 
/// Flux:
/// UI -> Event -> BLoC -> Repository -> async data -> State -> UI update

/// 3. IMUTABILITATE
/// -----------------
/// - Stările sunt imutabile (folosim copyWith pentru modificări)
/// - Nu modificăm direct lista de specialists
/// - Creăm o listă nouă cu elementele modificate
/// 
/// Exemplu:
/// ```dart
/// final updatedSpecialists = currentState.specialists.map((specialist) {
///   if (specialist.id == targetId) {
///     return specialist.copyWith(isFavorite: !specialist.isFavorite);
///   }
///   return specialist;
/// }).toList();
/// ```

/// 4. SEPARATION OF CONCERNS
/// --------------------------
/// - UI (HomePage) nu știe de logica de business
/// - BLoC nu știe de UI
/// - Repository nu știe de BLoC
/// - Fiecare componentă are responsabilități clare

/// 5. EQUATABLE
/// -------------
/// - Simplifică compararea stărilor
/// - BLoC emite o nouă stare doar dacă props-urile sunt diferite
/// - Optimizează rebuild-urile UI-ului
/// 
/// ```dart
/// class HomeLoaded extends Equatable {
///   final HomeData data;
///   
///   @override
///   List<Object?> get props => [data]; // folosit pentru ==
/// }
/// ```
