import 'package:flutter_bloc/flutter_bloc.dart';
import 'feed_event.dart';
import 'feed_state.dart';
import '../../domain/repositories/feed_repository.dart';

/// BLoC pentru gestionarea Feed-ului
/// Implementează Clean Architecture - Presentation Layer
class FeedBloc extends Bloc<FeedEvent, FeedState> {
  final FeedRepository repository;

  FeedBloc({required this.repository}) : super(const FeedInitial()) {
    on<LoadFeedData>(_onLoadFeedData);
    on<RefreshFeedData>(_onRefreshFeedData);
    on<ChangeApiVersion>(_onChangeApiVersion);
  }

  /// Handler pentru încărcarea datelor
  Future<void> _onLoadFeedData(
    LoadFeedData event,
    Emitter<FeedState> emit,
  ) async {
    emit(const FeedLoading());

    final result = await repository.getFeedData(apiVersion: event.apiVersion);

    result.fold(
      (failure) => emit(FeedError(failure.message)),
      (feedData) => emit(FeedLoaded(
        feedData: feedData,
        currentApiVersion: event.apiVersion,
      )),
    );
  }

  /// Handler pentru refresh
  Future<void> _onRefreshFeedData(
    RefreshFeedData event,
    Emitter<FeedState> emit,
  ) async {
    // Păstrăm starea curentă în timpul refresh-ului
    final currentState = state;
    String apiVersion = event.apiVersion;

    if (currentState is FeedLoaded) {
      apiVersion = currentState.currentApiVersion;
    }

    final result = await repository.getFeedData(apiVersion: apiVersion);

    result.fold(
      (failure) => emit(FeedError(failure.message)),
      (feedData) => emit(FeedLoaded(
        feedData: feedData,
        currentApiVersion: apiVersion,
      )),
    );
  }

  /// Handler pentru schimbarea versiunii API
  Future<void> _onChangeApiVersion(
    ChangeApiVersion event,
    Emitter<FeedState> emit,
  ) async {
    emit(const FeedLoading());

    final result = await repository.getFeedData(apiVersion: event.apiVersion);

    result.fold(
      (failure) => emit(FeedError(failure.message)),
      (feedData) => emit(FeedLoaded(
        feedData: feedData,
        currentApiVersion: event.apiVersion,
      )),
    );
  }
}
