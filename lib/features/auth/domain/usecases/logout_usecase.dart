import 'package:dartz/dartz.dart';
import 'package:flutter_technical_test/core/error/failures.dart';
import 'package:flutter_technical_test/features/auth/domain/repositories/auth_repository.dart';

class LogoutUseCase {
  const LogoutUseCase(this._repository);

  final AuthRepository _repository;

  Future<Either<Failure, Unit>> call() {
    return _repository.logout();
  }
}
