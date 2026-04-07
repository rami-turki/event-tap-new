import 'package:event_tap/core/constants/environment.dart';

class AuthApiConstants {
  // auth
  static const String login = "${Environment.baseUrl}/login";
  static const String register = "${Environment.baseUrl}/register";
  static const String deleteAccount = "${Environment.baseUrl}/client/deleting";

  // events
  static const String getPublicEvents =
      '${Environment.baseUrl}/public-events/search';
  static const String getPrivateEvents =
      '${Environment.baseUrl}/private-events/search';

  // categories
  static const String getCategories = '${Environment.baseUrl}/categories';

  // notifications
  static const String getNotifications =
      '${Environment.baseUrl}/notifications/index';

  // favorites
  static const String toggleFavorite = '${Environment.baseUrl}/categories';

  // users
  static const String getUsers = '${Environment.baseUrl}/followers/pupular';
}
