import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/seat_provider.dart';
import 'screens/seat_booking_screen.dart';

void main() {
  runApp(const BusSeatBookingApp());
}

class BusSeatBookingApp extends StatelessWidget {
  const BusSeatBookingApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => SeatProvider(),
      child: MaterialApp(
        title: 'Bus Seat Booking',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.blue,
            brightness: Brightness.light,
          ),
          useMaterial3: true,
          fontFamily: 'Roboto',
        ),
        home: const SeatBookingScreen(),
      ),
    );
  }
}
