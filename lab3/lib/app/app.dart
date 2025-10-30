import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/home_bloc.dart';
import '../bloc/home_event.dart';
import '../data/repos/home_repository.dart';
import 'router.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      // Inițializăm BLoC-ul cu repository-ul pentru date
      create: (context) => HomeBloc(
        repository: HomeRepository(),
      )..add(const LoadHomeData()), // Încărcăm datele imediat
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        title: 'MediCare',
        theme: ThemeData(
          useMaterial3: true,
          colorSchemeSeed: const Color(0xFF0F172A),
          brightness: Brightness.light,
        ),
        routerConfig: router,
      ),
    );
  }
}
