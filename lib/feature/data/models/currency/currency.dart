class Currency {
  final int? currencyId;
  final String? currencyUuId;
  final String currencyName;
  final String description;

  Currency({
    this.currencyId,
    this.currencyUuId,
    required this.currencyName,
    required this.description,
  });

  factory Currency.fromJson(Map<String, dynamic> json) {
    return Currency(
      currencyId: json['currency_id'],
      currencyUuId: json['currency_uuId'] ?? "",
      currencyName: json['currency_name'] ?? "",
      description: json['description'] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'currency_id': currencyId,
      'currency_uuId': currencyUuId,
      'currency_name': currencyName,
      'description': description,
    };
  }
}
