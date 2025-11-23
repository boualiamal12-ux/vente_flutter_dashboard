class Sale {
  final int id;
  final DateTime date;
  final String productName;
  final String employeeName;
  final int quantity;
  final double unitPrice;
  final double totalAmount;

  Sale({
    required this.id,
    required this.date,
    required this.productName,
    required this.employeeName,
    required this.quantity,
    required this.unitPrice,
  }) : totalAmount = quantity * unitPrice;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'date': date.toIso8601String(),
      'productName': productName,
      'employeeName': employeeName,
      'quantity': quantity,
      'unitPrice': unitPrice,
      'totalAmount': totalAmount,
    };
  }

  static Sale fromJson(Map<String, dynamic> json) {
    return Sale(
      id: json['id'],
      date: DateTime.parse(json['date']),
      productName: json['productName'],
      employeeName: json['employeeName'],
      quantity: json['quantity'],
      unitPrice: json['unitPrice'].toDouble(),
    );
  }
}