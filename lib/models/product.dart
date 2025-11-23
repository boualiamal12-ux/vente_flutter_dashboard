class Product {
  final int id;
  final String name;
  final String category;
  final String subCategory;
  final double costPrice;
  final double sellingPrice;
  final int stock;

  Product({
    required this.id,
    required this.name,
    required this.category,
    required this.subCategory,
    required this.costPrice,
    required this.sellingPrice,
    required this.stock,
  });

  double get margin => ((sellingPrice - costPrice) / costPrice * 100);
  double get profit => sellingPrice - costPrice;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'subCategory': subCategory,
      'costPrice': costPrice,
      'sellingPrice': sellingPrice,
      'stock': stock,
    };
  }

  static Product fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      name: json['name'],
      category: json['category'],
      subCategory: json['subCategory'],
      costPrice: json['costPrice'].toDouble(),
      sellingPrice: json['sellingPrice'].toDouble(),
      stock: json['stock'],
    );
  }
}