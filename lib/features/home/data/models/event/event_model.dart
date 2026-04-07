import 'package:event_tap/core/utils/helper_functions.dart';

class EventModel {
  final int id;
  final String name;
  final String description;
  final String city;
  final String? datesType;
  final dynamic status;
  final String? startDate;
  final String? endDate;
  final List<int>? days;
  final List<String> sliderImgs;
  final bool isAttending;
  final double rates;
  final int costRate;
  final int noProblemRate;
  final int? categoryId;
  final String? categoryName;
  final String? categoryIcon;
  final String? fee;
  final String? longitude;
  final String? latitude;
  final int attendeesCount;
  final bool? isRated;
  final bool isMyEvent;
  final bool isEventEnded;
  final String? createdAt;
  final int? clientId;
  final String? clientImg;
  final String? clientName;
  final bool isFollowing;
  final bool canReport;

  const EventModel({
    required this.id,
    required this.name,
    required this.description,
    required this.city,
    this.datesType,
    this.status,
    this.startDate,
    this.endDate,
    this.days,
    required this.sliderImgs,
    required this.isAttending,
    required this.rates,
    required this.costRate,
    required this.noProblemRate,
    this.categoryId,
    this.categoryName,
    this.categoryIcon,
    this.fee,
    this.longitude,
    this.latitude,
    required this.attendeesCount,
    this.isRated,
    required this.isMyEvent,
    required this.isEventEnded,
    this.createdAt,
    this.clientId,
    this.clientImg,
    this.clientName,
    required this.isFollowing,
    required this.canReport,
  });

  static const String _defaultImage =
      'https://cdn.eventtap.app/media/O8zNA0ru4rBBhf9k2VUMjqeQQsfKYZfHv9rXPltk.jpeg';

  factory EventModel.fromJson(Map<String, dynamic> json) {
    final clientCostRate = json['client_cost_rate'] as int? ?? 0;
    final clientNoProblemRate = json['client_no_problems_rate'] as int? ?? 0;
    final isRatedVal = clientCostRate > 0 || clientNoProblemRate > 0;

    final client = json['client'] as Map<String, dynamic>?;
    final hasClient = client != null && client.isNotEmpty;

    final sliderImgsRaw = json['slider_imgs'] as List<dynamic>?;
    final sliderImgs = (sliderImgsRaw != null && sliderImgsRaw.isNotEmpty)
        ? sliderImgsRaw.cast<String>()
        : [_defaultImage];

    final ratesRaw = json['rates'];
    final rates = ratesRaw is String
        ? double.tryParse(ratesRaw) ?? 0.0
        : (ratesRaw as num?)?.toDouble() ?? 0.0;

    final categoryIdRaw = json['category_id'];
    final categoryId = categoryIdRaw is String
        ? int.tryParse(categoryIdRaw)
        : categoryIdRaw as int?;

    return EventModel(
      id: json['id'] as int,
      name: json['name'] as String? ?? '',
      description: json['description'] as String? ?? '',
      city: json['city'] as String? ?? '',
      datesType: json['dates_type'] as String?,
      status: json['status'],
      startDate: json['start_date'] as String?,
      endDate: json['end_date'] as String?,
      days: (json['days'] as List<dynamic>?)?.cast<int>(),
      sliderImgs: sliderImgs,
      isAttending: json['is_attending'] == 1,
      rates: rates,
      costRate: clientCostRate,
      noProblemRate: clientNoProblemRate,
      attendeesCount: json['attendees_count'] as int? ?? 0,
      categoryId: categoryId,
      categoryName: json['category_name'] as String?,
      categoryIcon: json['category_icon'] as String?,
      fee: json['fee'] as String?,
      longitude: json['longitude'] as String?,
      latitude: json['latitude'] as String?,
      createdAt: json['created_at'] as String?,
      canReport: json['can_report'] as bool? ?? false,
      isRated: isRatedVal,
      isMyEvent: json['my_event'] as bool? ?? false,
      isEventEnded: HelperFunctions.isEventEnded(json['start_date'] as String?),
      clientId: hasClient ? client['id'] as int? : null,
      clientImg: hasClient ? client['photo_link'] as String? : null,
      clientName: hasClient ? client['name'] as String? : null,
      isFollowing: hasClient && client['is_following'] == 1,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'city': city,
      'dates_type': datesType,
      'status': status,
      'start_date': startDate,
      'end_date': endDate,
      'days': days,
      'slider_imgs': sliderImgs,
      'is_attending': isAttending ? 1 : 0,
      'rates': rates,
      'client_cost_rate': costRate,
      'client_no_problems_rate': noProblemRate,
      'attendees_count': attendeesCount,
      'category_id': categoryId,
      'category_name': categoryName,
      'category_icon': categoryIcon,
      'fee': fee,
      'longitude': longitude,
      'latitude': latitude,
      'created_at': createdAt,
      'can_report': canReport,
      'my_event': isMyEvent,
      'client': clientId != null
          ? {
              'id': clientId,
              'photo_link': clientImg,
              'name': clientName,
              'is_following': isFollowing ? 1 : 0,
            }
          : null,
    };
  }

  EventModel copyWith({
    int? id,
    String? name,
    String? description,
    String? city,
    String? datesType,
    dynamic status,
    String? startDate,
    String? endDate,
    List<int>? days,
    List<String>? sliderImgs,
    bool? isAttending,
    double? rates,
    int? costRate,
    int? noProblemRate,
    int? categoryId,
    String? categoryName,
    String? categoryIcon,
    String? fee,
    String? longitude,
    String? latitude,
    int? attendeesCount,
    bool? isRated,
    bool? isMyEvent,
    bool? isEventEnded,
    String? createdAt,
    int? clientId,
    String? clientImg,
    String? clientName,
    bool? isFollowing,
    bool? canReport,
  }) {
    return EventModel(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      city: city ?? this.city,
      datesType: datesType ?? this.datesType,
      status: status ?? this.status,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      days: days ?? this.days,
      sliderImgs: sliderImgs ?? this.sliderImgs,
      isAttending: isAttending ?? this.isAttending,
      rates: rates ?? this.rates,
      costRate: costRate ?? this.costRate,
      noProblemRate: noProblemRate ?? this.noProblemRate,
      categoryId: categoryId ?? this.categoryId,
      categoryName: categoryName ?? this.categoryName,
      categoryIcon: categoryIcon ?? this.categoryIcon,
      fee: fee ?? this.fee,
      longitude: longitude ?? this.longitude,
      latitude: latitude ?? this.latitude,
      attendeesCount: attendeesCount ?? this.attendeesCount,
      isRated: isRated ?? this.isRated,
      isMyEvent: isMyEvent ?? this.isMyEvent,
      isEventEnded: isEventEnded ?? this.isEventEnded,
      createdAt: createdAt ?? this.createdAt,
      clientId: clientId ?? this.clientId,
      clientImg: clientImg ?? this.clientImg,
      clientName: clientName ?? this.clientName,
      isFollowing: isFollowing ?? this.isFollowing,
      canReport: canReport ?? this.canReport,
    );
  }

  @override
  String toString() => 'EventModel(id: $id, name: $name, city: $city)';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EventModel && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;
}
