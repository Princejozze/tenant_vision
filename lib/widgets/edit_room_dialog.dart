
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/room.dart';
import '../providers/property_provider.dart';

class EditRoomDialog extends StatefulWidget {
  final String houseId;
  final Room room;

  const EditRoomDialog({super.key, required this.houseId, required this.room});

  @override
  State<EditRoomDialog> createState() => _EditRoomDialogState();
}

class _EditRoomDialogState extends State<EditRoomDialog> {
  final _formKey = GlobalKey<FormState>();
  late double _rent;
  late String _tenantName;

  @override
  void initState() {
    super.initState();
    _rent = widget.room.rent;
    _tenantName = widget.room.tenant?.name ?? '';
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      final propertyProvider = Provider.of<PropertyProvider>(context, listen: false);
      if (widget.room.isOccupied) {
        // If the room is occupied, we can only update the rent
        // or vacate the room.
        // For simplicity, we only allow rent updates here.
        // A separate "Vacate" button is on the RoomCard.
      } else {
        // If the room is not occupied, we can add a new tenant.
        if (_tenantName.isNotEmpty) {
          propertyProvider.addTenantToRoom(widget.houseId, widget.room.id, _tenantName, _rent);
        }
      }
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Edit Room ${widget.room.name}'),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              initialValue: _rent.toString(),
              decoration: const InputDecoration(labelText: 'Rent'),
              keyboardType: TextInputType.number,
              validator: (value) {
                if (value == null || double.tryParse(value) == null) {
                  return 'Please enter a valid rent amount.';
                }
                return null;
              },
              onSaved: (value) => _rent = double.parse(value!),
            ),
            if (!widget.room.isOccupied)
              TextFormField(
                initialValue: _tenantName,
                decoration: const InputDecoration(labelText: 'Tenant Name (Optional)'),
                onSaved: (value) => _tenantName = value!,
              ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: _submit,
          child: const Text('Save'),
        ),
      ],
    );
  }
}
