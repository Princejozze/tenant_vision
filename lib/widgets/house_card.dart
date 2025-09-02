import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../models/house.dart';

class HouseCard extends StatelessWidget {
  const HouseCard({super.key, required this.house});

  final House house;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.go('/house/${house.id}'),
      child: Card(
        margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Hero(
              tag: 'house_image_${house.id}',
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(16.0)),
                child: Image.network(
                  house.imageUrl,
                  height: 200,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: 200,
                      color: Colors.grey[300],
                      child: const Center(
                        child: Icon(Icons.business, color: Colors.grey, size: 50),
                      ),
                    );
                  },
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(house.name, style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 8.0),
                  Text(house.address, style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.grey[600])),
                  const SizedBox(height: 16.0),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildInfoChip('Total Rooms', house.totalRooms.toString(), context),
                      _buildInfoChip('Occupied', house.occupiedRooms.toString(), context),
                      _buildInfoChip('Vacancy', (house.totalRooms - house.occupiedRooms).toString(), context),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoChip(String label, String value, BuildContext context) {
    return Column(
      children: [
        Text(value, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
        Text(label, style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.grey)),
      ],
    );
  }
}
