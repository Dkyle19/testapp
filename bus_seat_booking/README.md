# Bus Seat Booking App 🚌

A Flutter Android application for booking bus seats with intuitive color-coded seat availability.

## Features

✨ **Color-Coded Seat States**
- **White**: Available seats (ready to book)
- **Red**: Unavailable seats (already booked)
- **Grey**: Reserved seats (selected by you)

🎨 **Modern UI Design**
- Gradient app bar
- Smooth animations
- Visual seat legend
- Real-time statistics
- Confirmation dialogs

📱 **Interactive Booking**
- Tap to select/deselect seats
- Multi-seat selection
- Clear selection option
- Booking confirmation

## Project Structure

```
lib/
├── main.dart                      # App entry point
├── models/
│   └── seat_model.dart           # Seat data model & enum
├── providers/
│   └── seat_provider.dart        # State management with Provider
├── screens/
│   └── seat_booking_screen.dart  # Main booking screen
└── widgets/
    └── seat_widget.dart          # Reusable seat component
```

## How to Run

### Prerequisites
- Flutter SDK installed
- Android Studio or VS Code with Flutter extensions
- Android device or emulator

### Installation Steps

1. **Navigate to project directory**
   ```bash
   cd c:\Users\MISPLUS\Desktop\Android\bus_seat_booking
   ```

2. **Get dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

## How to Use

1. **View Available Seats**: White seats with grey borders are available
2. **Select Seats**: Tap on white seats to reserve them (turns grey)
3. **Deselect**: Tap grey seats again to deselect
4. **Check Stats**: View available/reserved/booked counts at the bottom
5. **Book Seats**: Tap "Book X Seats" button
6. **Confirm**: Review your selection and confirm
7. **Done**: Reserved seats turn red (unavailable)

## Technical Details

- **State Management**: Provider package
- **UI Framework**: Flutter Material 3
- **Seat Layout**: 10 rows × 4 seats = 40 total seats
- **Animations**: Smooth 300ms transitions on seat state changes

## Customization

To modify the seat layout, edit `lib/providers/seat_provider.dart`:

```dart
// Change these values in _initializeSeats()
for (int row = 1; row <= 10; row++) {  // Number of rows
  for (int col = 1; col <= 4; col++) {  // Seats per row
```

## License

This project is created for demonstration purposes.
