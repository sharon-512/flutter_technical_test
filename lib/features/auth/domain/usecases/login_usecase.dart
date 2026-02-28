import 'package:dartz/dartz.dart';
import 'package:flutter_technical_test/core/error/failures.dart';
import 'package:flutter_technical_test/features/auth/domain/entities/app_user.dart';
import 'package:flutter_technical_test/features/auth/domain/repositories/auth_repository.dart';

class LoginUseCase {
  const LoginUseCase(this._repository);

  final AuthRepository _repository;

  Future<Either<Failure, AppUser>> call({required String email, required String password}) {
    return _repository.login(email: email, password: password);
  }
}
 