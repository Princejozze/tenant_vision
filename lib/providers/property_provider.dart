
import 'package:flutter/material.dart';
import '../models/house.dart';
import '../models/room.dart';
import '../models/tenant.dart';

class PropertyProvider with ChangeNotifier {
  final bool _isLoading = false;
  String? _errorMessage;

  final List<House> _houses = [
    House(
        id: 'h1',
        name: 'Sunnyvale Villa',
        address: '123 Main St, Sunnyvale, CA',
        imageUrl: 'https://picsum.photos/seed/h1/400/250',
        totalRooms: 2,
        occupiedRooms: 1,
        rooms: [
          Room(
              id: 'r1',
              name: '101',
              rent: 1200,
              isOccupied: true,
              tenant: Tenant(
                id: 't1',
                name: 'John Doe',
                houseName: 'Sunnyvale Villa',
                houseId: 'h1',
                roomId: 'r1',
                moveInDate: DateTime(2023, 8, 1),
              )),
          Room(id: 'r2', name: '102', rent: 1100, isOccupied: false),
        ]),
    House(
      id: 'h2',
      name: 'Lakeside Manor',
      address: '456 Lake Rd, Lakeside, TX',
      imageUrl: 'https://picsum.photos/seed/h2/400/250',
      totalRooms: 3,
      occupiedRooms: 1,
      rooms: [
        Room(id: 'r3', name: 'A', rent: 1500, isOccupied: false),
        Room(
            id: 'r4',
            name: 'B',
            rent: 1600,
            isOccupied: true,
            tenant: Tenant(
              id: 't2',
              name: 'Jane Smith',
              houseName: 'Lakeside Manor',
              houseId: 'h2',
              roomId: 'r4',
              moveInDate: DateTime(2023, 9, 15),
            )),
        Room(id: 'r5', name: 'C', rent: 1450, isOccupied: false),
      ],
    ),
  ];

  final List<Tenant> _tenantHistory = [];

  List<House> get houses => _houses;
  List<Tenant> get tenantHistory => _tenantHistory;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  House getHouseById(String id) {
    return _houses.firstWhere((house) => house.id == id);
  }

  Tenant? getTenantInRoom(String houseId, String roomId) {
    final house = getHouseById(houseId);
    final room = house.rooms.firstWhere((room) => room.id == roomId);
    return room.tenant;
  }

  void addHouse(House house) {
    _houses.add(house);
    notifyListeners();
  }

  void addTenantToRoom(String houseId, String roomId, String tenantName, double rent) {
    final houseIndex = _houses.indexWhere((h) => h.id == houseId);
    if (houseIndex == -1) return;

    final house = _houses[houseIndex];
    final roomIndex = house.rooms.indexWhere((r) => r.id == roomId);
    if (roomIndex == -1) return;

    final room = house.rooms[roomIndex];
    final newTenant = Tenant(
      id: DateTime.now().toString(),
      name: tenantName,
      houseName: house.name,
      houseId: houseId,
      roomId: roomId,
      moveInDate: DateTime.now(),
    );

    final updatedRoom = Room(
      id: room.id,
      name: room.name,
      rent: rent,
      isOccupied: true,
      tenant: newTenant,
    );

    house.rooms[roomIndex] = updatedRoom;
    house.occupiedRooms++;
    notifyListeners();
  }

  void removeTenantFromRoom(String houseId, String roomId) {
    final houseIndex = _houses.indexWhere((h) => h.id == houseId);
    if (houseIndex == -1) return;

    final house = _houses[houseIndex];
    final roomIndex = house.rooms.indexWhere((r) => r.id == roomId);
    if (roomIndex == -1) return;

    final room = house.rooms[roomIndex];
    if (room.tenant != null) {
      final removedTenant = room.tenant!;
      removedTenant.moveOutDate = DateTime.now();
      _tenantHistory.add(removedTenant);
    }

    final updatedRoom = Room(
      id: room.id,
      name: room.name,
      rent: room.rent, 
      isOccupied: false,
      tenant: null,
    );

    house.rooms[roomIndex] = updatedRoom;
    house.occupiedRooms--;
    notifyListeners();
  }
}
