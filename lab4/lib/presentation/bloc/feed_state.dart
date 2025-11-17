import 'package:equatable/equatable.dart';
import '../../domain/entities/feed_data.dart';

/// States pentru Feed BLoC
abstract class FeedState extends Equatable {
  const FeedState();

  @override
  List<Object?> get props => [];
}

/// Starea inițială
class FeedInitial extends FeedState {
  const FeedInitial();
}

/// Stare de loading
class FeedLoading extends FeedState {
  const FeedLoading();
}

/// Stare când datele sunt încărcate cu succes
class FeedLoaded extends FeedState {
  final FeedData feedData;
  final String currentApiVersion;

  const FeedLoaded({
    required this.feedData,
    required this.currentApiVersion,
  });

  @override
  List<Object?> get props => [feedData, currentApiVersion];

  /// Crează o copie cu modificări
  FeedLoaded copyWith({
    FeedData? feedData,
    String? currentApiVersion,
  }) {
    return FeedLoaded(
      feedData: feedData ?? this.feedData,
      currentApiVersion: currentApiVersion ?? this.currentApiVersion,
    );
  }
}

/// Stare de eroare
class FeedError extends FeedState {
  final String message;

  const FeedError(this.message);

  @override
  List<Object?> get props => [message];
}
