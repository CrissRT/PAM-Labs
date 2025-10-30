import 'package:go_router/go_router.dart';
import '../pages/home/home_page.dart';
import '../pages/doctor/doctor_details_page.dart';
import '../data/models/specialist_preview.dart';

final router = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      name: 'home',
      builder: (_, __) => const HomePage(),
      routes: [
        GoRoute(
          path: 'doctor/:id',
          name: 'doctor',
          builder: (context, state) {
            final id = state.pathParameters['id']!;
            final extra = state.extra;
            return DoctorDetailsPage(
              id: id,
              preview: extra is SpecialistPreview ? extra : null,
            );
          },
        ),
      ],
    ),
  ],
);
