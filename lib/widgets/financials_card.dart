import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../models/house.dart';

class FinancialsCard extends StatelessWidget {
  const FinancialsCard({super.key, required this.houses});

  final List<House> houses;

  @override
  Widget build(BuildContext context) {
    final totalRent = houses
        .expand((house) => house.rooms)
        .where((room) => room.isOccupied)
        .fold<double>(0, (sum, room) => sum + room.rent);

    final totalRooms = houses.fold<int>(0, (sum, house) => sum + house.totalRooms);
    final occupiedRooms = houses.fold<int>(0, (sum, house) => sum + house.occupiedRooms);
    final occupancyRate = totalRooms > 0 ? (occupiedRooms / totalRooms) * 100 : 0;

    final currencyFormatter = NumberFormat.currency(locale: 'en_US', symbol: '\$');

    return Card(
      margin: const EdgeInsets.all(16.0),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Financial Summary', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 24.0),
            _buildFinancialMetric(
              context,
              icon: Icons.attach_money,
              label: 'Total Monthly Rent',
              value: currencyFormatter.format(totalRent),
              color: Colors.green,
            ),
            const SizedBox(height: 16.0),
            _buildFinancialMetric(
              context,
              icon: Icons.pie_chart,
              label: 'Occupancy Rate',
              value: '${occupancyRate.toStringAsFixed(1)}%',
              color: Colors.orange,
            ),
             const SizedBox(height: 16.0),
            _buildFinancialMetric(
              context,
              icon: Icons.home,
              label: 'Total Properties',
              value: houses.length.toString(),
              color: Colors.blue,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFinancialMetric(BuildContext context, {required IconData icon, required String label, required String value, required Color color}) {
    return Row(
      children: [
        Icon(icon, color: color, size: 28),
        const SizedBox(width: 16.0),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.grey[600])),
            Text(value, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
          ],
        ),
      ],
    );
  }
}
