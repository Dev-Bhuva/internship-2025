import 'package:flutter/material.dart';
import '../models/movie.dart';
import '../widgets/poster_image.dart';

class MovieDetailScreen extends StatefulWidget {
  const MovieDetailScreen({super.key, required this.movie});

  final Movie movie;

  @override
  State<MovieDetailScreen> createState() => _MovieDetailScreenState();
}

class _MovieDetailScreenState extends State<MovieDetailScreen> {
  String? _selectedLanguage;

  @override
  Widget build(BuildContext context) {
    final Movie movie = widget.movie;
    return Scaffold(
      appBar: AppBar(title: Text(movie.title)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            AspectRatio(
              aspectRatio: 16 / 9,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: PosterImage(src: movie.posterUrl),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: <Widget>[
                Chip(label: Text(movie.genre)),
                const SizedBox(width: 8),
                Row(
                  children: <Widget>[
                    const Icon(Icons.star, color: Colors.amber),
                    const SizedBox(width: 4),
                    Text(movie.rating.toStringAsFixed(1)),
                  ],
                ),
                const SizedBox(width: 16),
                Row(
                  children: <Widget>[
                    const Icon(Icons.schedule),
                    const SizedBox(width: 4),
                    Text('${movie.durationMinutes} min'),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text('Release: ${movie.releaseDate.toLocal().toString().split(' ').first}'),
            const SizedBox(height: 12),
            Text(
              movie.title,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text(
              movie.description,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 16),
            Text('Available Languages', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: movie.languages.map((String lang) {
                final bool selected = _selectedLanguage == lang;
                return ChoiceChip(
                  label: Text(lang),
                  selected: selected,
                  onSelected: (_) => setState(() => _selectedLanguage = lang),
                );
              }).toList(),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: _selectedLanguage == null
                    ? null
                    : () {
                        Navigator.pushNamed(
                          context,
                          '/theatres',
                          arguments: <String, Object>{
                            'movie': movie,
                            'language': _selectedLanguage!,
                          },
                        );
                      },
                child: const Text('Select Theatre'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


