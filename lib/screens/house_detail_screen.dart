import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/property_provider.dart';
import '../widgets/room_card.dart';

class HouseDetailScreen extends StatelessWidget {
  const HouseDetailScreen({super.key, required this.houseId});

  final String houseId;

  @override
  Widget build(BuildContext context) {
    final house = Provider.of<PropertyProvider>(context).getHouseById(houseId);

    return Scaffold(
      appBar: AppBar(
        title: Text(house.name),
      ),
      body: house == null
          ? const Center(child: Text('Property not found.'))
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Hero(
                  tag: 'house_image_${house.id}',
                  child: Image.network(
                    house.imageUrl,
                    height: 250,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        height: 250,
                        color: Colors.grey[300],
                        child: const Center(
                          child: Icon(Icons.business, color: Colors.grey, size: 50),
                        ),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text(
                    'Rooms',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: house.rooms.length,
                    itemBuilder: (context, index) {
                      return RoomCard(houseId: houseId, room: house.rooms[index]);
                    },
                  ),
                ),
              ],
            ),
    );
  }
}
