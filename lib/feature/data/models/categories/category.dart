class Category {
  final int? categoryId;
  final String? categoryUuId;
  final String categoryName;
  final String categoryDescription;

  Category({
    this.categoryId,
    this.categoryUuId,
    required this.categoryName,
    required this.categoryDescription,
  });

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      categoryId: json["category_id"] ?? "",
      categoryUuId: json["category_uuid"] ?? "",
      categoryName: json["category_name"] ?? "",
      categoryDescription: json["description"] ?? "",
    );
  }
  Map<String, dynamic> toJson() {
    return {
      "category_id": categoryId,
      "category_uuid": categoryUuId,
      "category_name": categoryName,
      "description": categoryDescription,
    };
  }
}
