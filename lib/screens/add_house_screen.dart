import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/house.dart';
import '../models/room.dart';
import '../providers/property_provider.dart';

class AddHouseScreen extends StatefulWidget {
  const AddHouseScreen({super.key});

  @override
  State<AddHouseScreen> createState() => _AddHouseScreenState();
}

class _AddHouseScreenState extends State<AddHouseScreen> {
  final _formKey = GlobalKey<FormState>();
  String _name = '';
  String _address = '';
  int _totalRooms = 0;
  String _imageUrl = '';

  void _submit() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      final newHouse = House(
        id: DateTime.now().toString(),
        name: _name,
        address: _address,
        totalRooms: _totalRooms,
        occupiedRooms: 0,
        imageUrl: _imageUrl,
        rooms: List.generate(_totalRooms, (index) => Room(id: index.toString(), name: 'Room ${index + 1}', isOccupied: false, rent: 0)),
      );
      Provider.of<PropertyProvider>(context, listen: false).addHouse(newHouse);
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add New Property'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                decoration: const InputDecoration(labelText: 'Property Name'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a property name.';
                  }
                  return null;
                },
                onSaved: (value) => _name = value!,
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Address'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter an address.';
                  }
                  return null;
                },
                onSaved: (value) => _address = value!,
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Number of Rooms'),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || int.tryParse(value) == null || int.parse(value) <= 0) {
                    return 'Please enter a valid number of rooms.';
                  }
                  return null;
                },
                onSaved: (value) => _totalRooms = int.parse(value!),
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Image URL'),
                keyboardType: TextInputType.url,
                validator: (value) {
                  if (value == null || value.isEmpty || !Uri.parse(value).isAbsolute) {
                    return 'Please enter a valid image URL.';
                  }
                  return null;
                },
                onSaved: (value) => _imageUrl = value!,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _submit,
                child: const Text('Add Property'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
