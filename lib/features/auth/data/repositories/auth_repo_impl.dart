import 'package:dartz/dartz.dart';
import 'package:event_tap/core/failures/failure.dart';
import 'package:event_tap/features/auth/data/datasources/remote_login_data_source.dart';
import 'package:event_tap/features/auth/data/datasources/remote_register_data_source.dart';
import 'package:event_tap/features/auth/data/model/user_model.dart';
import 'package:event_tap/features/auth/domain/repositories/base_auth_repo.dart';

class AuthRepoImpl implements BaseAuthRepo {
  final RemoteLoginDataSource remoteLoginDataSource;
  final RemoteRegisterDataSource remoteRegisterDataSource;
  AuthRepoImpl({
    required this.remoteLoginDataSource,
    required this.remoteRegisterDataSource,
  });
  @override
  Future<Either<Failure, UserModel>> login(
    String email,
    String password,
  ) async {
    try {
      final result = await remoteLoginDataSource.login(email, password);
      return Right(result);
    } catch (e) {
      return Left(failureFromException(e));
    }
  }

  @override
  Future<Either<Failure, UserModel>> register(
    String email,
    String fullName,
    String password,
    String cpassword,
    String birthDate,
    int sex,
  ) async {
    try {
      final result = await remoteRegisterDataSource.register(
        fullName,
        email,
        password,
        cpassword,
        birthDate,
        sex,
      );
      return Right(result);
    } catch (e) {
      return Left(failureFromException(e));
    }
  }
}
