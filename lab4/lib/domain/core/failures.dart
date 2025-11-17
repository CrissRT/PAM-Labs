import 'package:equatable/equatable.dart';

/// Abstract Failure class pentru gestionarea erorilor
abstract class Failure extends Equatable {
  final String message;

  const Failure(this.message);

  @override
  List<Object?> get props => [message];
}

/// Failure pentru erori de server
class ServerFailure extends Failure {
  const ServerFailure(super.message);
}

/// Failure pentru erori de conexiune
class ConnectionFailure extends Failure {
  const ConnectionFailure(super.message);
}

/// Failure pentru erori de cache
class CacheFailure extends Failure {
  const CacheFailure(super.message);
}

/// Failure pentru erori de parsare
class ParsingFailure extends Failure {
  const ParsingFailure(super.message);
}
