import 'movie.dart';
import 'theatre.dart';
import 'showtime.dart';

class Booking {
  final String id;
  final Movie movie;
  final Theatre theatre;
  final ShowTime showTime;
  final List<String> seatLabels;

  const Booking({
    required this.id,
    required this.movie,
    required this.theatre,
    required this.showTime,
    required this.seatLabels,
  });
}


