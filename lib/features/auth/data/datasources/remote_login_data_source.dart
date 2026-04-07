import 'package:event_tap/core/constants/api_constants.dart';
import 'package:event_tap/core/network/api_consumer.dart';
import 'package:event_tap/features/auth/data/model/user_model.dart';

class RemoteLoginDataSource {
  final ApiConsumer api;
  RemoteLoginDataSource({required this.api});
  Future<UserModel> login(String email, String password) async {
    final response = await api.post(
      AuthApiConstants.login,
      data: {'email': email, 'password': password},
    );
    if (response is! Map) {
      throw FormatException('Login response must be a JSON object');
    }
    try {
      return UserModel.fromJson(Map<String, dynamic>.from(response));
    } on Object catch (e) {
      throw Exception('Could not parse login response: $e');
    }
  }
}
