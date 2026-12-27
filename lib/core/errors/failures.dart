import 'package:equatable/equatable.dart';

/// Domain-level error that the repositories return inside `Either`.
abstract class Failure extends Equatable {
  const Failure();

  @override
  List<Object?> get props => const [];
}

class ConnectionFailure extends Failure {
  const ConnectionFailure();
}

/// The request reached the server but it answered with an error.
class ServerFailure extends Failure {
  const ServerFailure({required this.errorMessage});

  final String errorMessage;

  @override
  List<Object?> get props => [errorMessage];
}

class EmptyCacheFailure extends Failure {
  const EmptyCacheFailure();
}
