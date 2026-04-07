//use case for login
import 'package:dartz/dartz.dart';
import 'package:event_tap/core/failures/failure.dart';
import 'package:event_tap/features/auth/data/model/user_model.dart';
import 'package:event_tap/features/auth/domain/repositories/base_auth_repo.dart';

class LoginUseCase {
  final BaseAuthRepo baseAuthRepo;
  LoginUseCase({required this.baseAuthRepo});
  Future<Either<Failure, UserModel>> call(String email, String password) async {
    return await baseAuthRepo.login(email, password);
  }
}
