import 'package:dartz/dartz.dart';
import 'package:flutter_technical_test/core/error/failures.dart';
import 'package:flutter_technical_test/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:flutter_technical_test/features/auth/domain/entities/app_user.dart';
import 'package:flutter_technical_test/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this._remote);

  final AuthRemoteDataSource _remote;
  AppUser? _active;

  @override
  Future<Option<AppUser>> getActiveUser() async {
    return optionOf(_active);
  }

  @override
  Future<Either<Failure, AppUser>> login({required String email, required String password}) async {
    try {
      final AppUser user = await _remote.login(email: email, password: password);
      _active = user;
      return Right<Failure, AppUser>(user);
    } catch (error) {
      return Left<Failure, AppUser>(ServerFailure(error.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> logout() async {
    try {
      await _remote.logout();
      _active = null;
      return const Right<Failure, Unit>(unit);
    } catch (error) {
      return Left<Failure, Unit>(ServerFailure(error.toString()));
    }
  }
}
