import 'package:flutter/material.dart';
import '../models/movie.dart';
import '../models/theatre.dart';
import '../models/showtime.dart';
import '../providers/booking_provider.dart';
import 'package:provider/provider.dart';

class SeatSelectionScreen extends StatefulWidget {
  const SeatSelectionScreen({super.key, required this.movie, required this.theatre, required this.showTime});

  final Movie movie;
  final Theatre theatre;
  final ShowTime showTime;

  @override
  State<SeatSelectionScreen> createState() => _SeatSelectionScreenState();
}

class _SeatSelectionScreenState extends State<SeatSelectionScreen> {
  static const int rows = 8;
  static const int cols = 12;

  // For demo, mark some seats as booked deterministically
  final Set<String> _booked = <String>{
    for (int r = 1; r < rows; r += 3)
      for (int c = 2; c < cols; c += 5) '${String.fromCharCode(65 + r)}${c + 1}',
  };
  final Set<String> _selected = <String>{};

  void _toggle(String label) {
    if (_booked.contains(label)) return;
    setState(() {
      if (_selected.contains(label)) {
        _selected.remove(label);
      } else {
        _selected.add(label);
      }
    });
  }

  void _bookNow() {
    if (_selected.isEmpty) return;
    context.read<BookingProvider>().addBooking(
      movie: widget.movie,
      theatre: widget.theatre,
      showTime: widget.showTime,
      seatLabels: _selected.toList()..sort(),
    );
    Navigator.pushNamed(context, '/confirm', arguments: <String, Object>{
      'movie': widget.movie,
      'theatre': widget.theatre,
      'showTime': widget.showTime,
      'seats': _selected.toList()..sort(),
    });
  }

  @override
  Widget build(BuildContext context) {
    final String showTimeLabel = TimeOfDay.fromDateTime(widget.showTime.dateTime).format(context);
    final String showDateLabel = widget.showTime.dateTime.toLocal().toString().split(' ').first;
    return Scaffold(
      appBar: AppBar(title: const Text('Select Seats')),
      body: SafeArea(
        child: Column(
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: Row(
              children: <Widget>[
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(widget.movie.title, style: Theme.of(context).textTheme.titleMedium),
                      const SizedBox(height: 2),
                      Text(widget.theatre.name),
                      Text('$showDateLabel • $showTimeLabel'),
                    ],
                  ),
                ),
                const Icon(Icons.event_seat),
                const SizedBox(width: 8),
              ],
            ),
          ),
          const SizedBox(height: 6),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 24),
            decoration: BoxDecoration(
              color: Colors.white12,
              borderRadius: BorderRadius.circular(24),
            ),
            child: const Text('SCREEN', style: TextStyle(letterSpacing: 6)),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(12),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: cols,
                mainAxisSpacing: 6,
                crossAxisSpacing: 6,
                childAspectRatio: 1,
              ),
              itemCount: rows * cols,
              itemBuilder: (BuildContext context, int index) {
                final int r = index ~/ cols;
                final int c = index % cols;
                final String label = '${String.fromCharCode(65 + r)}${c + 1}';
                final bool isBooked = _booked.contains(label);
                final bool isSelected = _selected.contains(label);
                Color color = Colors.green.shade400; // available
                if (isBooked) color = Colors.grey.shade700; // booked
                if (isSelected) color = Colors.redAccent.shade200; // selected
                return Tooltip(
                  message: label,
                  child: InkWell(
                    onTap: () => _toggle(label),
                    child: Container(
                      decoration: BoxDecoration(
                        color: color,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Center(
                        child: Text(
                          label,
                          style: const TextStyle(fontSize: 10),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    _legend(color: Colors.green.shade400, label: 'Available'),
                    const SizedBox(width: 12),
                    _legend(color: Colors.grey.shade700, label: 'Booked'),
                    const SizedBox(width: 12),
                    _legend(color: Colors.redAccent.shade200, label: 'Selected'),
                    const Spacer(),
                    Text('Selected: ${_selected.length}'),
                  ],
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: _selected.isEmpty ? null : _bookNow,
                    child: const Text('Book Now'),
                  ),
                ),
              ],
            ),
          ),
        ],
        ),
      ),
    );
  }

  Widget _legend({required Color color, required String label}) {
    return Row(
      children: <Widget>[
        Container(width: 16, height: 16, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(4))),
        const SizedBox(width: 6),
        Text(label),
      ],
    );
  }
}


