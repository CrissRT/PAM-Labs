import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../bloc/home_bloc.dart';
import '../../bloc/home_event.dart';
import '../../bloc/home_state.dart';

import 'widgets/quick_actions_grid.dart';
import 'widgets/specialities_strip.dart';
import 'widgets/specialists_carousel.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),
      appBar: _buildProfileAppBar(
        name: 'Tanvir Ahassan',
        location: 'Mirpur, Dhaka',
        avatar: const AssetImage('assets/images/avatar.png'),
      ),
      body: BlocBuilder<HomeBloc, HomeState>(
        builder: (context, state) {
          // Stare de loading - afișăm indicator
          if (state is HomeLoading) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 16),
                  Text(
                    'Se încarcă datele...',
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            );
          }
          
          // Stare de eroare - afișăm mesajul de eroare cu posibilitate de retry
          if (state is HomeError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 64, color: Colors.red),
                  const SizedBox(height: 16),
                  Text(
                    'Eroare: ${state.message}',
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.red),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    onPressed: () {
                      // Reîncărcăm datele
                      context.read<HomeBloc>().add(const LoadHomeData());
                    },
                    icon: const Icon(Icons.refresh),
                    label: const Text('Încearcă din nou'),
                  ),
                ],
              ),
            );
          }
          
          // Stare inițială - nu ar trebui să apară
          if (state is HomeInitial) {
            return const Center(child: Text('Inițializare...'));
          }
          
          // Stare de succes - afișăm datele
          if (state is HomeLoaded) {
            final data = state.homeData;
            
            return RefreshIndicator(
              // Pull-to-refresh pentru a reîncărca datele
              onRefresh: () async {
                context.read<HomeBloc>().add(const RefreshHomeData());
                // Așteptăm până se termină refresh-ul
                await Future.delayed(const Duration(milliseconds: 500));
              },
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
                children: [
                  const SearchWithQr(),
                  const SizedBox(height: 16),
                  QuickActionsGrid(items: data.quickActions),
                  const SizedBox(height: 16),
                  const Text(
                    'Specialities most relevant to you',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 24),
                  SpecialitiesStrip(items: data.specialities),
                  const SizedBox(height: 24),
                  const _HeaderRow(),
                  const SizedBox(height: 12),
                  SpecialistsCarousel(
                    items: state.specialists, // Folosim specialists din state
                    onTap: (doc) => context.push('/doctor/${doc.id}', extra: doc),
                    onFavoriteTap: (doc) {
                      // Toggle favorite prin BLoC
                      context.read<HomeBloc>().add(
                        ToggleFavoriteSpecialist(doc.id),
                      );
                    },
                  ),
                ],
              ),
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}

// ----- funcții/clase auxiliare rămân neschimbate mai jos -----

PreferredSizeWidget _buildProfileAppBar({
  required String name,
  required String location,
  required ImageProvider avatar,
  VoidCallback? onBellTap,
}) {
  return AppBar(
    elevation: 0,
    backgroundColor: Colors.white,
    systemOverlayStyle: SystemUiOverlayStyle.dark,
    toolbarHeight: 48,
    automaticallyImplyLeading: false,
    title: Row(
      children: [
        CircleAvatar(radius: 20, backgroundImage: avatar),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                location,
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w400,
                  color: Color(0xFF94A3B8),
                ),
              ),
            ],
          ),
        ),
      ],
    ),
    actions: [
      IconButton(
        onPressed: onBellTap,
        icon: const Icon(Icons.notifications_none_rounded, size: 26),
        color: const Color(0xFF475569),
        tooltip: 'Notifications',
      ),
      const SizedBox(width: 8),
    ],
  );
}

class SearchWithQr extends StatelessWidget {
  const SearchWithQr({
    super.key,
    this.hint = 'Search...',
    this.onChanged,
    this.onScan,
  });

  final String hint;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onScan;

  @override
  Widget build(BuildContext context) {
    const borderColor = Color(0xFFD9D9D9);
    const iconColor = Color(0xFF94A3B8);
    const radius = 10.0;
    const height = 44.0;

    return Row(
      children: [
        Expanded(
          child: Container(
            height: height,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(radius),
              border: Border.all(color: borderColor),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 12),
            alignment: Alignment.center,
            child: TextField(
              onChanged: onChanged,
              decoration: InputDecoration(
                hintText: hint,
                hintStyle: const TextStyle(color: Color(0xFF98A2B3)),
                border: InputBorder.none,
                isCollapsed: true,
                icon: const ImageIcon(
                  AssetImage('assets/images/search-normal.png'),
                  size: 18,
                  color: iconColor,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        ClipRRect(
          borderRadius: BorderRadius.circular(radius),
          child: Container(
            width: height,
            height: height,
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: borderColor),
              borderRadius: BorderRadius.circular(radius),
            ),
            child: IconButton(
              onPressed: onScan,
              icon: const ImageIcon(
                AssetImage('assets/images/scanner.png'),
                size: 22,
                color: iconColor,
              ),
              tooltip: 'Scan QR',
              splashRadius: 24,
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(
                minWidth: height,
                minHeight: height,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _HeaderRow extends StatelessWidget {
  const _HeaderRow();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: const [
        Text(
          'Specialists',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        Spacer(),
        Text(
          'View all ›',
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w400,
            color: Color(0xFF357A7B),
          ),
        ),
      ],
    );
  }
}
