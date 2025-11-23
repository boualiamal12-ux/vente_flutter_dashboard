class Employee {
  final int id;
  final String firstName;
  final String lastName;
  final String department;
  final DateTime hireDate;
  final int totalSales;
  final double totalRevenue;

  Employee({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.department,
    required this.hireDate,
    required this.totalSales,
    required this.totalRevenue,
  });

  String get fullName => '$firstName $lastName';
  double get averageSale => totalSales > 0 ? totalRevenue / totalSales : 0;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'firstName': firstName,
      'lastName': lastName,
      'department': department,
      'hireDate': hireDate.toIso8601String(),
      'totalSales': totalSales,
      'totalRevenue': totalRevenue,
    };
  }

  static Employee fromJson(Map<String, dynamic> json) {
    return Employee(
      id: json['id'],
      firstName: json['firstName'],
      lastName: json['lastName'],
      department: json['department'],
      hireDate: DateTime.parse(json['hireDate']),
      totalSales: json['totalSales'],
      totalRevenue: json['totalRevenue'].toDouble(),
    );
  }
}