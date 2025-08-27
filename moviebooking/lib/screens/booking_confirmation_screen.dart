import 'package:flutter/material.dart';
import '../models/movie.dart';
import '../models/theatre.dart';
import '../models/showtime.dart';

class BookingConfirmationScreen extends StatelessWidget {
  const BookingConfirmationScreen({super.key, required this.movie, required this.theatre, required this.showTime, required this.seats});

  final Movie movie;
  final Theatre theatre;
  final ShowTime showTime;
  final List<String> seats;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Booking Confirmed')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      const Icon(Icons.local_movies, size: 28),
                      const SizedBox(width: 8),
                      Text(movie.title, style: Theme.of(context).textTheme.titleLarge),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text('Theatre: ${theatre.name}'),
                  Text('Show: ${showTime.dateTime.toLocal()}'),
                  Text('Seats: ${seats.join(', ')}'),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => Navigator.pushNamedAndRemoveUntil(context, '/tickets', ModalRoute.withName('/home')),
                      child: const Text('Go to My Tickets'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}


