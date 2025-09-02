class Tenant {
  final String id;
  final String name;
  final String houseName;
  final String houseId;
  final String roomId;
  final DateTime moveInDate;
  DateTime? moveOutDate;

  Tenant({
    required this.id,
    required this.name,
    required this.houseName,
    required this.houseId,
    required this.roomId,
    required this.moveInDate,
    this.moveOutDate,
  });
}
