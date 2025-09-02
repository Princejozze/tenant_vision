
import 'package:flutter/material.dart';

import '../models/room.dart';
import 'edit_room_dialog.dart';

class RoomCard extends StatelessWidget {
  const RoomCard({
    super.key,
    required this.houseId,
    required this.room,
  });

  final String houseId;
  final Room room;

  @override
  Widget build(BuildContext context) {
    // Note: We get the tenant from the room itself, not from the provider directly.
    final tenant = room.tenant;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 4,
      shadowColor: Colors.black.withOpacity(0.1),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        title: Text(room.name, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 8.0),
          child: Text(
            room.isOccupied && tenant != null
                ? 'Occupied by: ${tenant.name}\nRent: \$${room.rent.toStringAsFixed(2)}'
                : 'Vacant\nRent: \$${room.rent.toStringAsFixed(2)}',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              room.isOccupied ? Icons.person : Icons.person_add_disabled_outlined,
              color: room.isOccupied ? Colors.green : Colors.orange,
            ),
          ],
        ),
        onTap: () => _showEditRoomDialog(context, houseId, room),
      ),
    );
  }

  void _showEditRoomDialog(BuildContext context, String houseId, Room room) {
    showDialog(
      context: context,
      builder: (ctx) => EditRoomDialog(houseId: houseId, room: room),
    );
  }
}

