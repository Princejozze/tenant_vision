import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/property_provider.dart';
import '../../widgets/tenant_history_card.dart';

class TenantHistoryTab extends StatelessWidget {
  const TenantHistoryTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<PropertyProvider>(
      builder: (context, propertyProvider, child) {
        if (propertyProvider.isLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (propertyProvider.errorMessage != null) {
          return Center(child: Text('Error: ${propertyProvider.errorMessage}'));
        } else if (propertyProvider.tenantHistory.isEmpty) {
          return const Center(
            child: Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                'No tenant history yet.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.only(top: 8.0, bottom: 8.0),
          itemCount: propertyProvider.tenantHistory.length,
          itemBuilder: (context, index) {
            final tenant = propertyProvider.tenantHistory[index];
            return TenantHistoryCard(tenant: tenant);
          },
        );
      },
    );
  }
}
