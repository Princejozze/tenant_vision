
import 'tenant.dart';

class Room {
  final String id;
  final String name;
  bool isOccupied;
  double rent;
  Tenant? tenant;

  Room({
    required this.id,
    required this.name,
    required this.isOccupied,
    required this.rent,
    this.tenant,
  });
}
