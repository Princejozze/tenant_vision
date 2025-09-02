import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/room.dart';
import '../models/tenant.dart';
import '../providers/property_provider.dart';

class EditRoomDialog extends StatefulWidget {
  final Room room;

  const EditRoomDialog({super.key, required this.room});

  @override
  State<EditRoomDialog> createState() => _EditRoomDialogState();
}

class _EditRoomDialogState extends State<EditRoomDialog> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _tenantNameController;
  late TextEditingController _rentController;
  DateTime? _startDate;

  @override
  void initState() {
    super.initState();
    _tenantNameController = TextEditingController(text: widget.room.tenant?.name);
    _rentController = TextEditingController(text: widget.room.rent.toString());
    _startDate = widget.room.tenant?.moveInDate;
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Edit Room'),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: _tenantNameController,
              decoration: const InputDecoration(labelText: 'Tenant Name'),
            ),
            TextFormField(
              controller: _rentController,
              decoration: const InputDecoration(labelText: 'Monthly Rent'),
              keyboardType: TextInputType.number,
              validator: (value) {
                if (value == null || double.tryParse(value) == null) {
                  return 'Please enter a valid rent amount';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: Text(_startDate == null
                      ? 'No start date selected'
                      : 'Start Date: ${MaterialLocalizations.of(context).formatShortDate(_startDate!)}'),
                ),
                TextButton(
                  onPressed: _presentDatePicker,
                  child: const Text('Choose Date'),
                )
              ],
            )
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: _saveForm,
          child: const Text('Save'),
        ),
      ],
    );
  }

  Future<void> _presentDatePicker() async {
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: _startDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (pickedDate != null && pickedDate != _startDate) {
      setState(() {
        _startDate = pickedDate;
      });
    }
  }

  void _saveForm() {
    if (_formKey.currentState!.validate()) {
      final tenantName = _tenantNameController.text;
      final rent = double.parse(_rentController.text);

      if (tenantName.isEmpty) {
        // Vacate tenant
        Provider.of<PropertyProvider>(context, listen: false)
            .vacateRoom(widget.room.id);
      } else {
        // Add/update tenant
        Provider.of<PropertyProvider>(context, listen: false).updateRoom(
          widget.room.id,
          rent,
          Tenant(name: tenantName, moveInDate: _startDate ?? DateTime.now()),
        );
      }
      Navigator.of(context).pop();
    }
  }
}
