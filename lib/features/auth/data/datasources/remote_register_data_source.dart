import 'package:event_tap/core/constants/api_constants.dart';
import 'package:event_tap/core/constants/app_constants.dart';
import 'package:event_tap/core/network/api_consumer.dart';
import 'package:event_tap/features/auth/data/model/user_model.dart';

class RemoteRegisterDataSource {
  final ApiConsumer api;
  RemoteRegisterDataSource({required this.api});
  Future<UserModel> register(
    String fullName,
    String email,
    String password,
    String cpassword,
    String birthDate,
    int sex,
  ) async {
    final response = await api.post(
      AuthApiConstants.register,
      data: {
        'name': fullName,
        'email': email,
        'password': password,
        'cpassword': cpassword,
        'birthDate': birthDate,
        'sex': sex,
        'language': AppConstants.defaultLanguageCode,
      },
    );
    if (response is! Map) {
      throw FormatException('Register response must be a JSON object');
    }
    try {
      return UserModel.fromJson(Map<String, dynamic>.from(response));
    } on Object catch (e) {
      throw Exception('Could not parse register response: $e');
    }
  }
}
