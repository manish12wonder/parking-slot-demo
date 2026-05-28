import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:parking_demo/bloc/parking_event.dart';
import 'package:parking_demo/bloc/parking_state.dart';
import 'package:parking_demo/models/parking_slot.dart';

class ParkingBloc extends Bloc<ParkingEvent, ParkingState> {
  ParkingBloc() : super(const ParkingState()) {
    on<ParkingSlotAdded>(_onSlotAdded);
    on<ParkingSlotDeleted>(_onSlotDeleted);
  }

  void _onSlotAdded(ParkingSlotAdded event, Emitter<ParkingState> emit) {
    final label = event.label?.trim();
    final slotLabel = (label!=null && label.isNotEmpty) ? label : 'Slot ${state.slots.length + 1}';
    final id = DateTime.now().microsecondsSinceEpoch.toString();
    final slot = ParkingSlot(id: id, label: slotLabel);
    emit(state.copyWith(slots: [...state.slots, slot])); //state.slots + [slot]
  }

  void _onSlotDeleted(ParkingSlotDeleted event, Emitter<ParkingState> emit) {
    emit(
      state.copyWith(
        slots: state.slots.where((s) => s.id != event.id).toList(growable: false),
      ),
    );
  }
}