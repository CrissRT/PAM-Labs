import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../presentation/bloc/feed_bloc.dart';
import '../presentation/bloc/feed_event.dart';
import '../data/datasources/feed_remote_data_source.dart';
import '../data/repositories/feed_repository_impl.dart';
import 'router.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    // Dependency Injection - Clean Architecture
    final remoteDataSource = FeedRemoteDataSource();
    final repository = FeedRepositoryImpl(remoteDataSource: remoteDataSource);

    return BlocProvider(
      // Inițializăm BLoC-ul cu repository-ul
      create: (context) => FeedBloc(
        repository: repository,
      )..add(const LoadFeedData()), // Încărcăm datele imediat
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        title: 'Course Feed - Clean Architecture',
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
