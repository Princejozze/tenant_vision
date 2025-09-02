import 'room.dart';

class House {
  final String id;
  final String name;
  final String address;
  final String imageUrl;
  final int totalRooms;
  int occupiedRooms;
  final List<Room> rooms;

  House({
    required this.id,
    required this.name,
    required this.address,
    required this.imageUrl,
    required this.totalRooms,
    required this.occupiedRooms,
    required this.rooms,
  });
}
