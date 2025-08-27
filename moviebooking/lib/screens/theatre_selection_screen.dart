import 'package:flutter/material.dart';
import '../models/movie.dart';
import '../models/theatre.dart';
import '../models/showtime.dart';
import '../data/dummy_data.dart';

class TheatreSelectionScreen extends StatelessWidget {
  const TheatreSelectionScreen({super.key, required this.movie, required this.language});

  final Movie movie;
  final String language;

  @override
  Widget build(BuildContext context) {
    final Map<String, List<ShowTime>> theatreToShows = <String, List<ShowTime>>{};
    for (final ShowTime show in kShowTimes) {
      if (show.movieId == movie.id && show.language == language) {
        theatreToShows.putIfAbsent(show.theatreId, () => <ShowTime>[]).add(show);
      }
    }

    return Scaffold(
      appBar: AppBar(title: Text('Theatres - $language')),
      body: ListView.separated(
        padding: const EdgeInsets.all(12),
        separatorBuilder: (_, __) => const Divider(height: 24),
        itemCount: theatreToShows.keys.length,
        itemBuilder: (BuildContext context, int index) {
          final String theatreId = theatreToShows.keys.elementAt(index);
          final Theatre theatre = kTheatres.firstWhere((Theatre t) => t.id == theatreId);
          final List<ShowTime> shows = theatreToShows[theatreId]!..sort((a, b) => a.dateTime.compareTo(b.dateTime));

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(theatre.name, style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 4),
              Text(theatre.location),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: shows.map((ShowTime s) {
                  return OutlinedButton(
                    onPressed: () {
                      Navigator.pushNamed(
                        context,
                        '/seats',
                        arguments: <String, Object>{
                          'movie': movie,
                          'theatre': theatre,
                          'showTime': s,
                        },
                      );
                    },
                    child: Text(TimeOfDay.fromDateTime(s.dateTime).format(context)),
                  );
                }).toList(),
              ),
            ],
          );
        },
      ),
    );
  }
}


