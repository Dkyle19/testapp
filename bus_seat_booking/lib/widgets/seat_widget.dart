import 'package:flutter/material.dart';
import '../models/seat_model.dart';

class SeatWidget extends StatelessWidget {
  final Seat seat;
  final VoidCallback onTap;

  const SeatWidget({
    Key? key,
    required this.seat,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Color seatColor;
    Color borderColor;
    IconData icon = Icons.event_seat;

    switch (seat.status) {
      case SeatStatus.available:
        seatColor = Colors.white;
        borderColor = Colors.grey.shade400;
        break;
      case SeatStatus.reserved:
        seatColor = Colors.grey.shade600;
        borderColor = Colors.grey.shade800;
        break;
      case SeatStatus.unavailable:
        seatColor = Colors.red.shade400;
        borderColor = Colors.red.shade600;
        break;
    }

    return GestureDetector(
      onTap: seat.isUnavailable ? null : onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        decoration: BoxDecoration(
          color: seatColor,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: borderColor, width: 2),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: seat.isAvailable ? Colors.grey.shade700 : Colors.white,
              size: 24,
            ),
            const SizedBox(height: 4),
            Text(
              seat.seatNumber,
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                color: seat.isAvailable ? Colors.grey.shade700 : Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
