class FoodDuration {
  final int? durationId;
  final String? durationUuId;
  final int durationInMin;
  final String description;

  FoodDuration({
    this.durationId,
    this.durationUuId,
    required this.durationInMin,
    required this.description,
  });

  factory FoodDuration.fromJson(Map<String, dynamic> json) {
    return FoodDuration(
      durationId: json["duration_id"],
      durationUuId: json["duration_uuid"],
      durationInMin: json["duration_in_min"],
      description: json["description"],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "duration_id": durationId,
      "duration_uuid": durationUuId,
      "duration_in_min": durationInMin,
      "description": description,
    };
  }
}
