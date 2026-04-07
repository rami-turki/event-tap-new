class NotificationModel {
  final String id;
  final String msg;
  final bool isActive;
  final int? socialContentId;
  final String createdAt;
  final int? commenterId;

  NotificationModel({
    required this.id,
    required this.msg,
    required this.isActive,
    this.socialContentId,
    this.commenterId,
    required this.createdAt,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      id: json['id'],
      msg: json['data']['message'],
      isActive: json['active'],
      socialContentId: json['entitiy']['social_content_id'],
      // commenterId: json['entitiy']['commenter']['id'],
      createdAt: json['created_at'],
    );
  }

  // to json
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'msg': msg,
      'isActive': isActive,
      'socialContentId': socialContentId,
      'commenterId': commenterId,
      'createdAt': createdAt,
    };
  }
}
