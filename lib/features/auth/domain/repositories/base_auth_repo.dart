import 'package:dartz/dartz.dart';
import 'package:event_tap/core/failures/failure.dart';
import 'package:event_tap/features/auth/data/model/user_model.dart';

abstract class BaseAuthRepo {
  //future either failure or user model
  Future<Either<Failure, UserModel>> login(String email, String password);
  Future<Either<Failure, UserModel>> register(
    String email,
    String fullName,
    String password,
    String cpassword,
    String birthDate,
    int sex,
  );
  // Future<Either<Failure, UserModel>> deleteAccount();
}
