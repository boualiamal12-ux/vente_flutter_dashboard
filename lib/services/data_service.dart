import 'package:flutter/foundation.dart';
import '../models/sale.dart';
import '../models/product.dart';
import '../models/employee.dart';

class DataService with ChangeNotifier {
  List<Sale> _sales = [];
  List<Product> _products = [];
  List<Employee> _employees = [];

  DataService() {
    _initializeData();
  }

  void _initializeData() {
    // Produits
    _products = [
      Product(
        id: 1,
        name: 'Ordinateur Portable',
        category: 'Informatique',
        subCategory: 'Portables',
        costPrice: 220.0,
        sellingPrice: 299.99,
        stock: 15,
      ),
      Product(
        id: 2,
        name: 'Souris Gaming',
        category: 'Accessoires',
        subCategory: 'Souris',
        costPrice: 45.0,
        sellingPrice: 89.99,
        stock: 32,
      ),
      Product(
        id: 3,
        name: 'Écran 24"',
        category: 'Périphériques',
        subCategory: 'Écrans',
        costPrice: 450.0,
        sellingPrice: 599.99,
        stock: 8,
      ),
      Product(
        id: 4,
        name: 'Clavier Mécanique',
        category: 'Accessoires',
        subCategory: 'Claviers',
        costPrice: 30.0,
        sellingPrice: 49.99,
        stock: 3,
      ),
    ];

    // Employés
    _employees = [
      Employee(
        id: 1,
        firstName: 'Jean',
        lastName: 'Dupont',
        department: 'Ventes',
        hireDate: DateTime(2023, 3, 15),
        totalSales: 45,
        totalRevenue: 12540.0,
      ),
      Employee(
        id: 2,
        firstName: 'Sophie',
        lastName: 'Martin',
        department: 'Ventes',
        hireDate: DateTime(2023, 6, 20),
        totalSales: 38,
        totalRevenue: 8540.0,
      ),
      Employee(
        id: 3,
        firstName: 'Pierre',
        lastName: 'Bernard',
        department: 'Ventes',
        hireDate: DateTime(2024, 1, 10),
        totalSales: 22,
        totalRevenue: 4320.0,
      ),
    ];

    // Ventes
    _sales = [
      Sale(
        id: 1,
        date: DateTime(2024, 1, 15),
        productName: 'Ordinateur Portable',
        employeeName: 'Jean Dupont',
        quantity: 2,
        unitPrice: 299.99,
      ),
      Sale(
        id: 2,
        date: DateTime(2024, 1, 14),
        productName: 'Souris Gaming',
        employeeName: 'Sophie Martin',
        quantity: 1,
        unitPrice: 89.99,
      ),
      Sale(
        id: 3,
        date: DateTime(2024, 1, 13),
        productName: 'Écran 24"',
        employeeName: 'Jean Dupont',
        quantity: 1,
        unitPrice: 599.99,
      ),
    ];
  }

  // Getters
  List<Sale> get sales => _sales;
  List<Product> get products => _products;
  List<Employee> get employees => _employees;

  // KPIs
  double get totalRevenue {
    return _sales.fold(0, (sum, sale) => sum + sale.totalAmount);
  }

  int get totalSales => _sales.length;

  double get averageCart {
    return totalSales > 0 ? totalRevenue / totalSales : 0;
  }

  String get topProduct {
    if (_sales.isEmpty) return 'Aucune vente';
    
    Map<String, double> productSales = {};
    for (var sale in _sales) {
      productSales.update(
        sale.productName,
        (value) => value + sale.totalAmount,
        ifAbsent: () => sale.totalAmount,
      );
    }
    
    var top = productSales.entries.reduce(
      (a, b) => a.value > b.value ? a : b,
    );
    
    return top.key;
  }

  // Méthodes d'ajout
  void addSale(Sale sale) {
    _sales.add(sale);
    notifyListeners();
  }

  void addProduct(Product product) {
    _products.add(product);
    notifyListeners();
  }

  void deleteSale(int id) {
    _sales.removeWhere((sale) => sale.id == id);
    notifyListeners();
  }

  void deleteProduct(int id) {
    _products.removeWhere((product) => product.id == id);
    notifyListeners();
  }

  // Top produits
  List<Map<String, dynamic>> get topProducts {
    Map<String, double> productRevenue = {};
    Map<String, int> productSales = {};
    
    for (var sale in _sales) {
      productRevenue.update(
        sale.productName,
        (value) => value + sale.totalAmount,
        ifAbsent: () => sale.totalAmount,
      );
      productSales.update(
        sale.productName,
        (value) => value + sale.quantity,
        ifAbsent: () => sale.quantity,
      );
    }
    
    List<Map<String, dynamic>> result = productRevenue.entries
        .map((entry) => {
              'name': entry.key,
              'revenue': entry.value,
              'sales': productSales[entry.key] ?? 0,
            })
        .toList();
    
    result.sort((a, b) => (b['revenue'] as double).compareTo(a['revenue'] as double));
    return result;
  }

  // Tendance mensuelle
  List<Map<String, dynamic>> get monthlyTrend {
    Map<String, double> monthlyRevenue = {};
    Map<String, int> monthlySales = {};
    
    for (var sale in _sales) {
      String monthKey = '${sale.date.year}-${sale.date.month}';
      String monthName = _getMonthName(sale.date.month);
      
      monthlyRevenue.update(
        monthKey,
        (value) => value + sale.totalAmount,
        ifAbsent: () => sale.totalAmount,
      );
      monthlySales.update(
        monthKey,
        (value) => value + 1,
        ifAbsent: () => 1,
      );
    }
    
    return monthlyRevenue.entries
        .map((entry) => {
              'month': _getMonthName(int.parse(entry.key.split('-')[1])),
              'revenue': entry.value,
              'sales': monthlySales[entry.key] ?? 0,
            })
        .toList();
  }

  String _getMonthName(int month) {
    switch (month) {
      case 1: return 'Jan';
      case 2: return 'Fév';
      case 3: return 'Mar';
      case 4: return 'Avr';
      case 5: return 'Mai';
      case 6: return 'Juin';
      case 7: return 'Juil';
      case 8: return 'Aoû';
      case 9: return 'Sep';
      case 10: return 'Oct';
      case 11: return 'Nov';
      case 12: return 'Déc';
      default: return '';
    }
  }
}