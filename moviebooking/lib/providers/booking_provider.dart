import 'package:flutter/foundation.dart';
import '../models/booking.dart';
import '../models/movie.dart';
import '../models/theatre.dart';
import '../models/showtime.dart';

class BookingProvider extends ChangeNotifier {
  final List<Booking> _bookings = <Booking>[];

  List<Booking> get bookings => List<Booking>.unmodifiable(_bookings);

  void addBooking({
    required Movie movie,
    required Theatre theatre,
    required ShowTime showTime,
    required List<String> seatLabels,
  }) {
    final Booking booking = Booking(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      movie: movie,
      theatre: theatre,
      showTime: showTime,
      seatLabels: List<String>.from(seatLabels),
    );
    _bookings.add(booking);
    notifyListeners();
  }
}


