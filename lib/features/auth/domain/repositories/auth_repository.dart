import 'package:dartz/dartz.dart';
import 'package:flutter_technical_test/core/error/failures.dart';
import 'package:flutter_technical_test/features/auth/domain/entities/app_user.dart';

abstract class AuthRepository {
  Future<Either<Failure, AppUser>> login({required String email, required String password});
  Future<Either<Failure, Unit>> logout();
  Future<Option<AppUser>> getActiveUser();
}
