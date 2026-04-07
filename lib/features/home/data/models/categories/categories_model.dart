class CategoriesModel {
  final int id;
  final String? name;
  final String? desc;
  final String? thumb_img;
  final String? icon_img;
  final int? is_favorite;

  CategoriesModel({
    required this.id,
    required this.name,
    required this.desc,
    required this.thumb_img,
    required this.icon_img,
    required this.is_favorite,
  });

  // from json
  factory CategoriesModel.fromJson(Map<String, dynamic> json) {
    return CategoriesModel(
      id: json['id'] ?? 0,
      name: json['name'],
      desc: json['desc'],
      thumb_img: json['thumb_img'],
      icon_img: json['icone_img'],
      is_favorite: json['is_favorite'],
    );
  }

  // to json
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'desc': desc,
      'thumb_img': thumb_img,
      'icone_img': icon_img,
      'is_favorite': is_favorite,
    };
  }

  bool get isFavorite => (is_favorite ?? 0) == 1;

  CategoriesModel copyWith({
    int? id,
    String? name,
    String? desc,
    String? thumb_img,
    String? icon_img,
    int? is_favorite,
  }) {
    return CategoriesModel(
      id: id ?? this.id,
      name: name ?? this.name,
      desc: desc ?? this.desc,
      thumb_img: thumb_img ?? this.thumb_img,
      icon_img: icon_img ?? this.icon_img,
      is_favorite: is_favorite ?? this.is_favorite,
    );
  }
}
