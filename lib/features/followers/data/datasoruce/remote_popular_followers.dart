import 'package:event_tap/core/constants/api_constants.dart';
import 'package:event_tap/core/network/api_consumer.dart';
import 'package:event_tap/features/followers/data/model/follower_model.dart';

class RemotePopularFollowers {
  final ApiConsumer api;
  RemotePopularFollowers({required this.api});
  Future<List<FollowerModel>> getPopularFollowers({required int page}) async {
    final response = await api.post(
      AuthApiConstants.getUsers,
      requiresAuth: true,
      queryParameters: {'page': page},
    );
    // response is json currentPage = 1, data[list of followers]
    if (response is Map) {
      final data = response['data'] as List;
      return data.map((e) => FollowerModel.fromJson(e)).toList();
    }
    throw FormatException('Popular followers response must be a JSON object');
  }
}
