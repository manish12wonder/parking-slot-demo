import 'package:parking_demo/models/parking_slot.dart';

class ParkingState {
  const ParkingState({this.slots = const []});

  final List<ParkingSlot> slots;

  ParkingState copyWith({List<ParkingSlot>? slots}) {
    return ParkingState(slots: slots ?? this.slots);
  }

}