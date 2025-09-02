import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/property_provider.dart';
import '../../widgets/house_card.dart';

class CurrentHousesTab extends StatelessWidget {
  const CurrentHousesTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<PropertyProvider>(
      builder: (context, propertyProvider, child) {
        if (propertyProvider.isLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (propertyProvider.errorMessage != null) {
          return Center(child: Text('Error: ${propertyProvider.errorMessage}'));
        } else if (propertyProvider.houses.isEmpty) {
          return const Center(
            child: Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                'No properties added yet. Tap the "Add Property" button to get started!',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.only(top: 8.0, bottom: 80.0), // Padding for FAB
          itemCount: propertyProvider.houses.length,
          itemBuilder: (context, index) {
            final house = propertyProvider.houses[index];
            return HouseCard(house: house);
          },
        );
      },
    );
  }
}
