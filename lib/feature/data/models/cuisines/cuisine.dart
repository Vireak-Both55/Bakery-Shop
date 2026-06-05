class Cuisine {
  final int? cuisineId;
  final String? cuisineUuId;
  final String cuisineName;
  final String description;

  Cuisine({
    this.cuisineId,
    this.cuisineUuId,
    required this.cuisineName,
    required this.description,
  });

  factory Cuisine.fromJson(Map<String, dynamic> json) {
    return Cuisine(
      cuisineId: json["cuisine_id"],
      cuisineUuId: json["cuisine_uuid"],
      cuisineName: json["cuisine_name"],
      description: json['description'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "cuisine_id": cuisineId,
      "cuisine_uuid": cuisineUuId,
      "cuisine_name": cuisineName,
      'description': description,
    };
  }
}
