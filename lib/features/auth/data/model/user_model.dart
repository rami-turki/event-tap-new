/// Matches the login/user JSON from `eventtap.app` (field names & types as returned).
class UserModel {
  UserModel({
    this.id,
    this.name,
    this.nickName,
    this.email,
    this.status,
    this.enableNotifications,
    this.enableCommenting,
    this.enableLiking,
    this.fcmId,
    this.photoLink,
    this.language,
    this.facebookUserId,
    this.googleUserId,
    this.appleUserId,
    this.sex,
    this.maxFreeEvents,
    this.freeEvents,
    this.paidEvents,
    this.longitude,
    this.latitude,
    this.apiToken,
    this.birthDate,
    this.lastLogin,
    this.expireSubscription,
    this.createdAt,
    this.updatedAt,
    this.referralClientId,
  });

  final int? id;
  final String? name;
  final String? nickName;
  final String? email;
  final String? status;
  final int? enableNotifications;
  final int? enableCommenting;
  final int? enableLiking;
  final String? fcmId;
  final String? photoLink;
  final String? language;
  final String? facebookUserId;
  final String? googleUserId;
  final String? appleUserId;
  final int? sex;
  /// API sends this as a string, e.g. `"2"`.
  final String? maxFreeEvents;
  final int? freeEvents;
  final int? paidEvents;
  /// API sends decimal degrees as strings.
  final String? longitude;
  final String? latitude;
  final String? apiToken;
  final String? birthDate;
  final String? lastLogin;
  final String? expireSubscription;
  final String? createdAt;
  final String? updatedAt;
  final String? referralClientId;

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as int?,
      name: json['name'] as String? ?? json['nick_name'] as String?,
      nickName: json['nick_name'] as String?,
      email: json['email'] as String?,
      status: json['status'] as String?,
      enableNotifications: json['enable_notifications'] as int?,
      enableCommenting: json['enable_commenting'] as int?,
      enableLiking: json['enable_liking'] as int?,
      fcmId: json['fcm_id'] as String?,
      photoLink: json['photo_link'] as String?,
      language: json['language'] as String?,
      facebookUserId: json['facebook_user_id'] as String?,
      googleUserId: json['google_user_id'] as String?,
      appleUserId: json['apple_user_id'] as String?,
      sex: json['sex'] as int?,
      maxFreeEvents: json['max_free_events'] as String?,
      freeEvents: json['free_events'] as int?,
      paidEvents: json['paid_events'] as int?,
      longitude: json['longitude'] as String?,
      latitude: json['latitude'] as String?,
      apiToken: json['api_token'] as String?,
      birthDate: json['birth_date'] as String?,
      lastLogin: json['last_login'] as String?,
      expireSubscription: json['expire_subscription'] as String?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
      referralClientId: json['referral_client_id'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'nick_name': nickName,
      'email': email,
      'status': status,
      'enable_notifications': enableNotifications,
      'enable_commenting': enableCommenting,
      'enable_liking': enableLiking,
      'fcm_id': fcmId,
      'photo_link': photoLink,
      'language': language,
      'facebook_user_id': facebookUserId,
      'google_user_id': googleUserId,
      'apple_user_id': appleUserId,
      'sex': sex,
      'max_free_events': maxFreeEvents,
      'free_events': freeEvents,
      'paid_events': paidEvents,
      'longitude': longitude,
      'latitude': latitude,
      'api_token': apiToken,
      'birth_date': birthDate,
      'last_login': lastLogin,
      'expire_subscription': expireSubscription,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'referral_client_id': referralClientId,
      'savedAt': DateTime.now().toIso8601String(),
    };
  }
}
