import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/property_provider.dart';
import '../../widgets/financials_card.dart';

class FinancialsTab extends StatelessWidget {
  const FinancialsTab({super.key});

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
                'No financial data available. Add a property to see a summary.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            ),
          );
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.only(top: 8.0, bottom: 8.0),
          child: Column(
            children: [
              FinancialsCard(houses: propertyProvider.houses),
              // Additional financial widgets can be added here in the future
            ],
          ),
        );
      },
    );
  }
}
