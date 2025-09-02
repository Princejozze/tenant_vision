import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../models/tenant.dart';

class TenantHistoryCard extends StatelessWidget {
  const TenantHistoryCard({super.key, required this.tenant});

  final Tenant tenant;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(tenant.name, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8.0),
            Text('Property: ${tenant.houseName}', style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: 8.0),
            Row(
              children: [
                const Icon(Icons.calendar_today, size: 16, color: Colors.grey),
                const SizedBox(width: 8),
                Text('Moved In: ${DateFormat.yMMMd().format(tenant.moveInDate)}'),
              ],
            ),
            if (tenant.moveOutDate != null)
              Padding(
                padding: const EdgeInsets.only(top: 4.0),
                child: Row(
                  children: [
                    const Icon(Icons.calendar_today, size: 16, color: Colors.grey),
                    const SizedBox(width: 8),
                    Text('Moved Out: ${DateFormat.yMMMd().format(tenant.moveOutDate!)}'),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
