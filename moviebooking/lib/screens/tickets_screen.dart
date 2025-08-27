import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/booking_provider.dart';

class TicketsScreen extends StatelessWidget {
  const TicketsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Tickets')),
      body: Consumer<BookingProvider>(
        builder: (BuildContext context, BookingProvider provider, _) {
          if (provider.bookings.isEmpty) {
            return const Center(child: Text('No tickets booked yet.'));
          }
          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: provider.bookings.length,
            itemBuilder: (BuildContext context, int index) {
              final booking = provider.bookings[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Row(
                        children: <Widget>[
                          const Icon(Icons.confirmation_number_outlined),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              booking.movie.title,
                              style: Theme.of(context).textTheme.titleMedium,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(booking.theatre.name),
                      Text('Show: ${booking.showTime.dateTime.toLocal()}'),
                      Text('Seats: ${booking.seatLabels.join(', ')}'),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}


