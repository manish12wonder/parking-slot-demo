import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:parking_demo/bloc/parking_bloc.dart';
import 'package:parking_demo/presentation/parking_slot_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
        create: (_) => ParkingBloc(),
      child: MaterialApp(
        title: 'Parking Slot Management',
          theme: ThemeData(),
        home: const ParkingSlotPage(),
      ),
    );
  }
}