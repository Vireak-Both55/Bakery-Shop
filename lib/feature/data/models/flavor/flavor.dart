class Flavor {
  final int? flavorId;
  final String? flavorUuId;
  final String flavorName;
  final String? description;

  Flavor({
    this.flavorId,
    this.flavorUuId,
    required this.flavorName,
    this.description,
  });
  factory Flavor.fromJson(Map<String, dynamic> json) {
    return Flavor(
      flavorId: json["flavor_id"],
      flavorUuId: json["flavor_uuid"],
      description: json["description"],
      flavorName: json["flavor_name"],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "flavor_id": flavorId,
      "flavor_uuid": flavorUuId,
      "flavor_name": flavorName,
      "description": description,
    };
  }
}
