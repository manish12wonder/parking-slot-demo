import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:parking_demo/bloc/parking_event.dart';

import '../bloc/parking_bloc.dart';
import '../bloc/parking_state.dart';

class ParkingSlotPage extends StatelessWidget {
  const ParkingSlotPage({super.key});

  Future<void> _showAddSlotDialog(BuildContext context) async {
    final String? label = await showDialog<String> (
      context: context,
      builder: (dialogContext) => const _AddParkingSlotAlert()
    );

    if(label != null && context.mounted) {
      context.read<ParkingBloc>().add(ParkingSlotAdded(label: label.isEmpty ? null : label));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Parking Slot Details'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: BlocBuilder<ParkingBloc, ParkingState>(
        builder: (context, state) {
          if (state.slots.isEmpty) {
            return const Center(child: Text('No data available'));
          }
          return ListView.builder(
            padding: const EdgeInsets.all(12),
              itemCount: state.slots.length,
              itemBuilder: (context, index) {
              final parkingSlot = state.slots[index];
              return Card(
                child: ListTile(
                  leading: const Icon(Icons.local_parking),
                  title: Text(parkingSlot.label),
                  subtitle: Text(
                    'ID: ${parkingSlot.id}',
                        style: Theme.of(context).textTheme.bodySmall,
                  ),
                  trailing: IconButton(
                      onPressed: () => {
                        context.read<ParkingBloc>().add(ParkingSlotDeleted(id: parkingSlot.id),),
                      },
                      icon: const Icon(Icons.delete),
                    tooltip: 'Delete slot',
                  ),
                ),
              );
              }
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
          onPressed: () =>
            _showAddSlotDialog(context),
          child: const Icon(Icons.add),
          ),
    );
  }
}

class _AddParkingSlotAlert extends StatefulWidget {
  const _AddParkingSlotAlert();

  @override
  State<_AddParkingSlotAlert> createState() => _AddParkingSlotAlertState();
}

class _AddParkingSlotAlertState extends State<_AddParkingSlotAlert> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Add parking slot'),
      content: TextField(
        controller: _controller,
        decoration: const InputDecoration(
          labelText: 'Label (optional)',
          hintText: 'Enter slot label (optional)',
        ),
        autofocus: true,
        textCapitalization: TextCapitalization.characters,
        onSubmitted: (_) => Navigator.of(context).pop(_controller.text.trim()),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.of(context).pop(), child: Text('Cancel')),
        FilledButton(onPressed: () => Navigator.of(context).pop(_controller.text.trim()),
            child: Text('Add')),
      ],
    );
  }
}
