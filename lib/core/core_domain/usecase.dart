import 'package:equatable/equatable.dart';

/// Generic UseCase contract.
/// Each UseCase receives [Params] and returns a [Future<ResultType>].
abstract class UseCase<ResultType, Params> {
  Future<ResultType> call(Params params);
}

/// Default [NoParams] object for use cases that don’t need parameters.
class NoParams extends Equatable {
  @override
  List<Object?> get props => [];
}
