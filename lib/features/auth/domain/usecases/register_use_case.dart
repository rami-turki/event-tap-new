import 'package:dartz/dartz.dart';
import 'package:event_tap/core/failures/failure.dart';
import 'package:event_tap/features/auth/data/model/user_model.dart';
import 'package:event_tap/features/auth/domain/repositories/base_auth_repo.dart';

class RegisterUseCase {
  final BaseAuthRepo baseAuthRepo;
  RegisterUseCase({required this.baseAuthRepo});
  // in regiter there is also value 'sex' if 0 = male if 1 female
  Future<Either<Failure, UserModel>> call(
    String fullName,
    String password,
    String cpassword,
    String birthDate,
    String email,
    int sex,
  ) async {
    return baseAuthRepo.register(
      email,
      fullName,
      password,
      cpassword,
      birthDate,

      sex,
    );
  }
}
