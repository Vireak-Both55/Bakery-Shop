class Level {
  final int? levelId;
  final String? levelUuid;
  final String levelName;
  final String description;

  Level({
    this.levelId,
    this.levelUuid,
    required this.levelName,
    required this.description,
  });

  factory Level.fromJson(Map<String, dynamic> json) {
    return Level(
      levelId: json["level_id"],
      levelUuid: json["level_uuid"],
      levelName: json["level_name"],
      description: json["description"],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "level_id": levelId,
      "level_uuid": levelUuid,
      "level_name": levelName,
      "description": description,
    };
  }
}
