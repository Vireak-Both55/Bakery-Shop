class Size {
  final int? sizeId;
  final String? sizeUuId;
  final String sizeName;
  final String decription;

  Size({
    this.sizeId,
    this.sizeUuId,
    required this.sizeName,
    required this.decription,
  });

  factory Size.fromJson(Map<String, dynamic> json) {
    return Size(
      sizeId: json["size_id"],
      sizeUuId: json["size_uuid"],
      sizeName: json["size_name"],
      decription: json["description"],
    );
  }

  Map<String, dynamic> toJson() {
    return {"size_name": sizeName, "description": decription};
  }
}
