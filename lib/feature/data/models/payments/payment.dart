class Payment {
  final int? paymentTypeId;
  final String? paymentTypeUuId;
  final String paymentTypeName;
  final String? description;

  Payment({
    this.paymentTypeId,
    this.paymentTypeUuId,
    required this.paymentTypeName,
    this.description,
  });

  factory Payment.fromJson(Map<String, dynamic> json) {
    return Payment(
      paymentTypeId: json["payment_type_id"] ?? "",
      paymentTypeUuId: json["payment_type_uuid"] ?? "",
      paymentTypeName: json["payment_type_name"] ?? "",
      description: json["description"] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {"payment_type_name": paymentTypeName, "description": description};
  }
}
