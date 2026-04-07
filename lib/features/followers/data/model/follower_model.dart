class FollowerModel {
  final int id;
  final String name;
  final String photoLink;
  final String? maxFreeEvents;
  final String? freeEvents;
  final int? followsCount;
  final int? isFollowed;
  final int? eventsCount;

  FollowerModel({
    required this.id,
    required this.name,
    required this.photoLink,
    required this.maxFreeEvents,
    required this.freeEvents,
    this.eventsCount,
    this.followsCount,
    this.isFollowed,
  });

  // from json
  factory FollowerModel.fromJson(Map<String, dynamic> json) {
    return FollowerModel(
      id: _toInt(json['id']) ?? 0,
      name: (json['name'] ?? '').toString(),
      photoLink: (json['photo_link'] ?? '').toString(),
      maxFreeEvents: json['max_free_events']?.toString(),
      freeEvents: json['free_events']?.toString(),
      followsCount: _toInt(json['follows_count']),
      isFollowed: _toInt(json['is_followed']),
      eventsCount: _toInt(json['events_count']),
    );
  }

  // to json
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'photo_link': photoLink,
      'max_free_events': maxFreeEvents,
      'free_events': freeEvents,
      'follows_count': followsCount,
      'is_followed': isFollowed,
      'events_count': eventsCount,
    };
  }

  static int? _toInt(dynamic value) {
    if (value == null) return null;
    if (value is int) return value;
    if (value is bool) return value ? 1 : 0;
    if (value is double) return value.toInt();
    if (value is String) return int.tryParse(value);
    return null;
  }
}
