import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/feed_bloc.dart';
import '../bloc/feed_event.dart';
import '../bloc/feed_state.dart';
import '../../domain/entities/course.dart';

/// Pagina principală pentru afișarea Feed-ului
/// Implementează Clean Architecture - Presentation Layer
class FeedPage extends StatelessWidget {
  const FeedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Course Feed'),
        actions: [
          PopupMenuButton<String>(
            onSelected: (version) {
              context.read<FeedBloc>().add(ChangeApiVersion(version));
            },
            itemBuilder: (context) => [
              const PopupMenuItem(value: 'v1', child: Text('API V1')),
              const PopupMenuItem(value: 'v2', child: Text('API V2')),
              const PopupMenuItem(value: 'v3', child: Text('API V3')),
              const PopupMenuItem(value: 'v4', child: Text('API V4')),
              const PopupMenuItem(value: 'v5', child: Text('API V5')),
            ],
          ),
        ],
      ),
      body: BlocBuilder<FeedBloc, FeedState>(
        builder: (context, state) {
          if (state is FeedInitial) {
            // Încărcăm datele la prima deschidere
            context.read<FeedBloc>().add(const LoadFeedData());
            return const Center(child: CircularProgressIndicator());
          }

          if (state is FeedLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is FeedError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.error_outline, size: 64, color: Colors.red[300]),
                  const SizedBox(height: 16),
                  Text(
                    'Error: ${state.message}',
                    style: const TextStyle(fontSize: 16),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      context.read<FeedBloc>().add(const LoadFeedData());
                    },
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          if (state is FeedLoaded) {
            return RefreshIndicator(
              onRefresh: () async {
                context.read<FeedBloc>().add(RefreshFeedData(
                  apiVersion: state.currentApiVersion,
                ));
                // Așteptăm să se schimbe starea
                await Future.delayed(const Duration(milliseconds: 500));
              },
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  // User Info
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          CircleAvatar(
                            backgroundColor: Theme.of(context).primaryColor,
                            child: Text(
                              state.feedData.user.name[0].toUpperCase(),
                              style: const TextStyle(color: Colors.white),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  state.feedData.user.name,
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  '${state.feedData.user.notifications} notifications',
                                  style: const TextStyle(color: Colors.grey),
                                ),
                              ],
                            ),
                          ),
                          Chip(
                            label: Text(state.currentApiVersion.toUpperCase()),
                            backgroundColor: Theme.of(context).primaryColor.withValues(alpha: 0.2),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Continue Watching
                  if (state.feedData.continueWatching.isNotEmpty) ...[
                    const Text(
                      'Continue Watching',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 12),
                    ...state.feedData.continueWatching.map((course) => 
                      _CourseCard(course: course, showProgress: true),
                    ),
                    const SizedBox(height: 24),
                  ],

                  // Categories
                  if (state.feedData.categories.isNotEmpty) ...[
                    const Text(
                      'Categories',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: state.feedData.categories.map((category) => 
                        Chip(label: Text(category.name)),
                      ).toList(),
                    ),
                    const SizedBox(height: 24),
                  ],

                  // Suggestions
                  if (state.feedData.suggestions.isNotEmpty) ...[
                    const Text(
                      'Suggested for You',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 12),
                    ...state.feedData.suggestions.map((course) => 
                      _CourseCard(course: course),
                    ),
                    const SizedBox(height: 24),
                  ],

                  // Top Courses
                  if (state.feedData.topCourses.isNotEmpty) ...[
                    const Text(
                      'Top Courses',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 12),
                    ...state.feedData.topCourses.map((course) => 
                      _CourseCard(course: course),
                    ),
                  ],
                ],
              ),
            );
          }

          return const Center(child: Text('Unknown state'));
        },
      ),
    );
  }
}

/// Widget pentru afișarea unui curs
class _CourseCard extends StatelessWidget {
  final Course course;
  final bool showProgress;

  const _CourseCard({
    required this.course,
    this.showProgress = false,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image
          Image.network(
            course.image,
            height: 180,
            width: double.infinity,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => Container(
              height: 180,
              color: Colors.grey[300],
              child: const Icon(Icons.image_not_supported, size: 64),
            ),
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null) return child;
              return Container(
                height: 180,
                color: Colors.grey[200],
                child: Center(
                  child: CircularProgressIndicator(
                    value: loadingProgress.expectedTotalBytes != null
                        ? loadingProgress.cumulativeBytesLoaded /
                            loadingProgress.expectedTotalBytes!
                        : null,
                  ),
                ),
              );
            },
          ),
          
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  course.title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  course.institute,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.star, size: 16, color: Colors.amber),
                    const SizedBox(width: 4),
                    Text(
                      course.rating.toString(),
                      style: const TextStyle(fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
                if (showProgress && course.progress != null) ...[
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: course.progress! / 100,
                      minHeight: 6,
                      backgroundColor: Colors.grey[300],
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${course.progress}% complete',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
