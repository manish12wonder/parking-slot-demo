abstract class ParkingEvent {
  const ParkingEvent();
}

final class ParkingSlotAdded extends ParkingEvent {
  const ParkingSlotAdded({this.label});
  final String? label;
}

final class ParkingSlotDeleted extends ParkingEvent {
  const ParkingSlotDeleted({this.id});
  final String? id;
}