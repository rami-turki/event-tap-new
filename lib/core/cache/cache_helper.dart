import 'dart:convert';
import 'dart:typed_data';

import 'package:event_tap/features/followers/data/model/follower_model.dart';
import 'package:event_tap/features/home/data/models/categories/categories_model.dart';
import 'package:event_tap/features/home/data/models/event/event_model.dart';
import 'package:event_tap/features/home/data/models/event/private_events_page_result.dart';
import 'package:event_tap/features/home/data/models/event/public_events_page_result.dart';
import 'package:event_tap/features/home/data/models/notifications/notifications_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CacheHelper {
  CacheHelper({required SharedPreferences sharedPreferences})
    : _prefs = sharedPreferences;

  final SharedPreferences _prefs;

  static const String _tokenKey = 'api_token';
  static const String _userIdKey = 'user_id';
  static const String _userEmailKey = 'user_email';
  static const String _userNameKey = 'user_name';

  Future<bool> saveToken(String token) async {
    return await _prefs.setString(_tokenKey, token);
  }

  String? getToken() {
    return _prefs.getString(_tokenKey);
  }

  Future<bool> removeToken() async {
    return await _prefs.remove(_tokenKey);
  }

  bool hasToken() {
    return _prefs.containsKey(_tokenKey) &&
        (_prefs.getString(_tokenKey)?.isNotEmpty ?? false);
  }

  Future<bool> saveUserId(int userId) async {
    return await _prefs.setInt(_userIdKey, userId);
  }

  int? getUserId() {
    return _prefs.getInt(_userIdKey);
  }

  Future<bool> saveUserEmail(String email) async {
    return await _prefs.setString(_userEmailKey, email);
  }

  String? getUserEmail() {
    return _prefs.getString(_userEmailKey);
  }

  Future<bool> saveUserName(String name) async {
    return await _prefs.setString(_userNameKey, name);
  }

  String? getUserName() {
    return _prefs.getString(_userNameKey);
  }

  Future<void> saveUserData({
    required String token,
    int? userId,
    String? email,
    String? name,
  }) async {
    await saveToken(token);
    if (userId != null) await saveUserId(userId);
    if (email != null) await saveUserEmail(email);
    if (name != null) await saveUserName(name);
  }

  Future<void> clearUserData() async {
    await _prefs.remove(_tokenKey);
    await _prefs.remove(_userIdKey);
    await _prefs.remove(_userEmailKey);
    await _prefs.remove(_userNameKey);
  }

  Future<bool> clearAll() async {
    return await _prefs.clear();
  }

  Future<void> saveCategories(List<CategoriesModel> categories) async {
    final json = jsonEncode(categories.map((e) => e.toJson()).toList());
    await _prefs.setString('categories', json);
  }

  Future<List<CategoriesModel>> getCategories() async {
    final raw = _prefs.getString('categories');
    if (raw == null || raw.isEmpty) {
      return [];
    }
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! List) return [];
      return decoded
          .map(
            (e) => CategoriesModel.fromJson(
              Map<String, dynamic>.from(e as Map<dynamic, dynamic>),
            ),
          )
          .toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> saveFollowers(List<FollowerModel> followers) async {
    final json = jsonEncode(followers.map((e) => e.toJson()).toList());
    await _prefs.setString('followers', json);
  }

  String _imageKey(String url) =>
      'img_${base64UrlEncode(utf8.encode(url.trim()))}';

  Future<void> saveImageBytes({
    required String url,
    required Uint8List bytes,
  }) async {
    await _prefs.setString(_imageKey(url), base64Encode(bytes));
  }

  Uint8List? getImageBytes(String url) {
    final raw = _prefs.getString(_imageKey(url));
    if (raw == null || raw.isEmpty) return null;
    try {
      return base64Decode(raw);
    } catch (_) {
      return null;
    }
  }

  bool hasImage(String url) => _prefs.containsKey(_imageKey(url));

  String _followerImageKey(String url) => 'follower_image_$url';

  Future<void> saveFollowerImageBytes({
    required String url,
    required Uint8List bytes,
  }) async {
    await saveImageBytes(url: url, bytes: bytes);
  }

  Uint8List? getFollowerImageBytes(String url) {
    final byLegacyKey = _prefs.getString(_followerImageKey(url));
    if (byLegacyKey != null && byLegacyKey.isNotEmpty) {
      try {
        return base64Decode(byLegacyKey);
      } catch (_) {}
    }
    return getImageBytes(url);
  }

  bool hasFollowerImage(String url) =>
      _prefs.containsKey(_followerImageKey(url)) || hasImage(url);

  Future<void> savePublicEventsPage(PublicEventsPageResult pageResult) async {
    final raw = jsonEncode({
      'current_page': pageResult.currentPage,
      'last_page': pageResult.lastPage,
      'total': pageResult.total,
      'events': pageResult.events.map((e) => e.toJson()).toList(),
    });
    await _prefs.setString('public_events_page', raw);
  }

  PublicEventsPageResult? getPublicEventsPage() {
    final raw = _prefs.getString('public_events_page');
    if (raw == null || raw.isEmpty) return null;
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map) return null;
      final map = Map<String, dynamic>.from(decoded);
      final eventsRaw = map['events'];
      final events = eventsRaw is List
          ? eventsRaw
                .map(
                  (e) => EventModel.fromJson(
                    Map<String, dynamic>.from(e as Map<dynamic, dynamic>),
                  ),
                )
                .toList()
          : <EventModel>[];
      return PublicEventsPageResult(
        events: events,
        currentPage: (map['current_page'] as num?)?.toInt() ?? 1,
        lastPage: (map['last_page'] as num?)?.toInt() ?? 1,
        total: (map['total'] as num?)?.toInt() ?? events.length,
      );
    } catch (_) {
      return null;
    }
  }

  // get followers
  Future<List<FollowerModel>> getFollowers() async {
    final raw = _prefs.getString('followers');
    if (raw == null || raw.isEmpty) {
      return [];
    }
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! List) return [];
      return decoded
          .map(
            (e) => FollowerModel.fromJson(
              Map<String, dynamic>.from(e as Map<dynamic, dynamic>),
            ),
          )
          .toList();
    } catch (_) {
      return [];
    }
  }

  // save notifications
  Future<void> saveNotifications(List<NotificationModel> notifications) async {
    // Keep the same shape expected by NotificationModel.fromJson
    // so reading from local behaves exactly like reading from remote.
    final json = jsonEncode(
      notifications
          .map(
            (e) => {
              'id': e.id,
              'data': {'message': e.msg},
              'active': e.isActive,
              'entitiy': {
                'social_content_id': e.socialContentId,
                if (e.commenterId != null) 'commenter': {'id': e.commenterId},
              },
              'created_at': e.createdAt,
            },
          )
          .toList(),
    );
    await _prefs.setString('notifications', json);
  }

  Future<List<NotificationModel>> getNotificationsList() async {
    final raw = _prefs.getString('notifications');
    if (raw == null || raw.isEmpty) {
      return [];
    }
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! List) return [];
      return decoded
          .map(
            (e) => NotificationModel.fromJson(
              Map<String, dynamic>.from(e as Map<dynamic, dynamic>),
            ),
          )
          .toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> savePrivateEventsPage({
    int? categoryId,
    required int page,
    String? text,
    int? cityId,
    String? from,
    String? to,
    String? longitude,
    String? latitude,
    required PrivateEventsPageResult pageResult,
  }) async {
    final raw = jsonEncode({
      'current_page': pageResult.currentPage,
      'last_page': pageResult.lastPage,
      'total': pageResult.total,
      'events': pageResult.events.map((e) => e.toJson()).toList(),
    });
    await _prefs.setString(
      'private_events_page_${categoryId}_$page _$text _$cityId _$from _$to _$longitude _$latitude',
      raw,
    );
  }

  PrivateEventsPageResult? getPrivateEventsPage({
    int? categoryId,
    required int page,
    String? text,
    int? cityId,
    String? from,
    String? to,
    String? longitude,
    String? latitude,
  }) {
    final raw = _prefs.getString(
      'private_events_page_${categoryId}_$page _$text _$cityId _$from _$to _$longitude _$latitude',
    );
    if (raw == null || raw.isEmpty) return null;
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map) return null;
      final map = Map<String, dynamic>.from(decoded);
      final eventsRaw = map['events'];
      final events = eventsRaw is List
          ? eventsRaw
                .map(
                  (e) => EventModel.fromJson(
                    Map<String, dynamic>.from(e as Map<dynamic, dynamic>),
                  ),
                )
                .toList()
          : <EventModel>[];
      return PrivateEventsPageResult(
        events: events,
        currentPage: (map['current_page'] as num?)?.toInt() ?? 1,
        lastPage: (map['last_page'] as num?)?.toInt() ?? 1,
        total: (map['total'] as num?)?.toInt() ?? events.length,
      );
    } catch (_) {
      return null;
    }
  }

  Future<void> savePrivateEventImageBytes({
    required String url,
    required Uint8List bytes,
  }) async {
    await saveImageBytes(url: url, bytes: bytes);
  }

  Uint8List? getPrivateEventImageBytes(String url) {
    return getImageBytes(url);
  }

  bool hasPrivateEventImage(String url) => hasImage(url);
}
