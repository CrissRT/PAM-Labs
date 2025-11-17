import 'package:equatable/equatable.dart';

/// Events pentru Feed BLoC
abstract class FeedEvent extends Equatable {
  const FeedEvent();

  @override
  List<Object?> get props => [];
}

/// Event pentru încărcarea datelor feed-ului
class LoadFeedData extends FeedEvent {
  final String apiVersion;

  const LoadFeedData({this.apiVersion = 'v1'});

  @override
  List<Object?> get props => [apiVersion];
}

/// Event pentru refresh-ul datelor
class RefreshFeedData extends FeedEvent {
  final String apiVersion;

  const RefreshFeedData({this.apiVersion = 'v1'});

  @override
  List<Object?> get props => [apiVersion];
}

/// Event pentru schimbarea versiunii API
class ChangeApiVersion extends FeedEvent {
  final String apiVersion;

  const ChangeApiVersion(this.apiVersion);

  @override
  List<Object?> get props => [apiVersion];
}
