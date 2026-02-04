import 'package:flutter/foundation.dart';
import '../models/seat_model.dart';

class SeatProvider extends ChangeNotifier {
  final List<Seat> _seats = [];

  SeatProvider() {
    _initializeSeats();
  }

  List<Seat> get seats => _seats;

  List<Seat> get reservedSeats =>
      _seats.where((seat) => seat.isReserved).toList();

  int get reservedCount => reservedSeats.length;

  int get availableCount =>
      _seats.where((seat) => seat.isAvailable).toList().length;

  int get unavailableCount =>
      _seats.where((seat) => seat.isUnavailable).toList().length;

  void _initializeSeats() {
    // Create 40 seats (10 rows x 4 seats per row)
    for (int row = 1; row <= 10; row++) {
      for (int col = 1; col <= 4; col++) {
        String seatNumber = '${row.toString().padLeft(2, '0')}${String.fromCharCode(64 + col)}';
        
        // Mark some seats as unavailable for demonstration
        SeatStatus initialStatus = SeatStatus.available;
        if ([3, 7, 15, 22, 28, 33].contains(_seats.length + 1)) {
          initialStatus = SeatStatus.unavailable;
        }
        
        _seats.add(Seat(
          seatNumber: seatNumber,
          status: initialStatus,
        ));
      }
    }
  }

  void toggleSeat(int index) {
    if (index >= 0 && index < _seats.length) {
      final seat = _seats[index];
      if (!seat.isUnavailable) {
        seat.toggleReservation();
        notifyListeners();
      }
    }
  }

  void confirmBooking() {
    for (var seat in _seats) {
      if (seat.isReserved) {
        seat.status = SeatStatus.unavailable;
      }
    }
    notifyListeners();
  }

  void resetReservations() {
    for (var seat in _seats) {
      if (seat.isReserved) {
        seat.status = SeatStatus.available;
      }
    }
    notifyListeners();
  }
}
