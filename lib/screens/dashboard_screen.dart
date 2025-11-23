import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/data_service.dart';
import '../models/employee.dart'; // IMPORT AJOUTÉ

class DashboardScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Tableau de Bord'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Consumer<DataService>(
          builder: (context, dataService, child) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // KPI Cards
                _buildKPICards(dataService),
                SizedBox(height: 24),
                
                // Top Produits
                _buildTopProducts(dataService),
                SizedBox(height: 24),
                
                // Performance Employés
                _buildEmployeePerformance(dataService),
                SizedBox(height: 24),
                
                // Tendance Mensuelle
                _buildMonthlyTrend(dataService),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildKPICards(DataService dataService) {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      children: [
        _buildKPICard(
          'Chiffre d\'Affaires',
          '${dataService.totalRevenue.toStringAsFixed(2)} €',
          Icons.euro,
          Colors.green,
        ),
        _buildKPICard(
          'Total Ventes',
          dataService.totalSales.toString(),
          Icons.shopping_cart,
          Colors.blue,
        ),
        _buildKPICard(
          'Panier Moyen',
          '${dataService.averageCart.toStringAsFixed(2)} €',
          Icons.account_balance_wallet,
          Colors.orange,
        ),
        _buildKPICard(
          'Produit Star',
          dataService.topProduct,
          Icons.star,
          Colors.purple,
        ),
      ],
    );
  }

  Widget _buildKPICard(String title, String value, IconData icon, Color color) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: color),
            SizedBox(height: 8),
            Text(
              value,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.grey[800],
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 4),
            Text(
              title,
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[600],
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopProducts(DataService dataService) {
    final topProducts = dataService.topProducts.take(5).toList();
    
    return Card(
      elevation: 4,
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Top 5 Produits',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 16),
            ...topProducts.asMap().entries.map((entry) {
              final index = entry.key;
              final product = entry.value;
              return _buildProductItem(index + 1, product);
            }).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildProductItem(int rank, Map<String, dynamic> product) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: _getRankColor(rank),
        child: Text(
          rank.toString(),
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      title: Text(
        product['name'],
        style: TextStyle(fontWeight: FontWeight.w500),
      ),
      subtitle: Text('${product['sales']} ventes'),
      trailing: Text(
        '${product['revenue'].toStringAsFixed(2)} €',
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: Colors.green,
        ),
      ),
    );
  }

  Widget _buildEmployeePerformance(DataService dataService) {
    final employees = dataService.employees;
    
    return Card(
      elevation: 4,
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Performance des Employés',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 16),
            ...employees.map((employee) => _buildEmployeeItem(employee)).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildEmployeeItem(Employee employee) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 4),
      child: Padding(
        padding: EdgeInsets.all(12),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: Colors.blue[100],
              child: Icon(Icons.person, color: Colors.blue),
            ),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    employee.fullName,
                    style: TextStyle(fontWeight: FontWeight.w500),
                  ),
                  SizedBox(height: 4),
                  LinearProgressIndicator(
                    value: employee.totalRevenue / 15000,
                    backgroundColor: Colors.grey[200],
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.green),
                  ),
                ],
              ),
            ),
            SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '${employee.totalRevenue.toStringAsFixed(2)} €',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
                Text(
                  '${employee.totalSales} ventes',
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMonthlyTrend(DataService dataService) {
    final monthlyTrend = dataService.monthlyTrend;
    
    return Card(
      elevation: 4,
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Tendance Mensuelle',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 16),
            Container(
              height: 200,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: monthlyTrend.length,
                itemBuilder: (context, index) {
                  final month = monthlyTrend[index];
                  final maxRevenue = monthlyTrend.fold(0.0, (max, m) => (m['revenue'] as double) > max ? (m['revenue'] as double) : max);
                  final height = ((month['revenue'] as double) / maxRevenue) * 150;
                  
                  return Container(
                    width: 80,
                    margin: EdgeInsets.symmetric(horizontal: 8),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          '${(month['revenue'] as double).toStringAsFixed(0)} €',
                          style: TextStyle(fontSize: 10),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 4),
                        Container(
                          height: height,
                          width: 30,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.bottomCenter,
                              end: Alignment.topCenter,
                              colors: [Colors.blue, Colors.green],
                            ),
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          month['month'],
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                        Text(
                          '${month['sales']} ventes',
                          style: TextStyle(fontSize: 10, color: Colors.grey),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _getRankColor(int rank) {
    switch (rank) {
      case 1: return Colors.amber;
      case 2: return Colors.grey;
      case 3: return Colors.brown;
      default: return Colors.blue;
    }
  }
}