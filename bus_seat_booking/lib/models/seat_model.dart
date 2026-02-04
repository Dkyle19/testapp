enum SeatStatus {
  available,
  reserved,
  unavailable,
}

class Seat {
  final String seatNumber;
  SeatStatus status;

  Seat({
    required this.seatNumber,
    this.status = SeatStatus.available,
  });

  bool get isAvailable => status == SeatStatus.available;
  bool get isReserved => status == SeatStatus.reserved;
  bool get isUnavailable => status == SeatStatus.unavailable;

  void toggleReservation() {
    if (status == SeatStatus.available) {
      status = SeatStatus.reserved;
    } else if (status == SeatStatus.reserved) {
      status = SeatStatus.available;
    }
    // Unavailable seats cannot be toggled
  }
}
