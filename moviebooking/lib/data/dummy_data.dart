import '../models/movie.dart';
import '../models/theatre.dart';
import '../models/showtime.dart';

final List<Movie> kRecentMovies = <Movie>[
  Movie(
    id: 'm1',
    title: 'War 2',
    description: 'An action-packed sequel with high-octane stunts and drama.',
    posterUrl: 'assets/posters/war_2.jpg',
    genre: 'Action',
    durationMinutes: 142,
    rating: 8.1,
    releaseDate: DateTime(2025, 1, 10),
    languages: kLanguages,
  ),
  Movie(
    id: 'm2',
    title: 'F1',
    description: 'A pulse-racing story set in the world of Formula racing.',
    posterUrl: 'assets/posters/f1.jpg',
    genre: 'Sport',
    durationMinutes: 126,
    rating: 7.7,
    releaseDate: DateTime(2025, 1, 3),
    languages: kLanguages,
  ),
  Movie(
    id: 'm3',
    title: 'Coolie',
    description: 'A family entertainer with comedy, music, and action.',
    posterUrl: 'assets/posters/coolie.jpg',
    genre: 'Family',
    durationMinutes: 138,
    rating: 7.4,
    releaseDate: DateTime(2025, 1, 20),
    languages: kLanguages,
  ),
  Movie(
    id: 'm4',
    title: 'Vash (Level 2)',
    description: 'A supernatural thriller delving deeper into the unknown.',
    posterUrl: 'assets/posters/vash_level_2.jpg',
    genre: 'Thriller',
    durationMinutes: 120,
    rating: 7.9,
    releaseDate: DateTime(2025, 2, 1),
    languages: kLanguages,
  ),
];

final List<Movie> kUpcomingMovies = <Movie>[
  Movie(
    id: 'm5',
    title: 'Avatar Fire Ash',
    description: 'Return to Pandora as new elemental forces rise.',
    posterUrl: 'assets/posters/avatar_fire_ash.jpg',
    genre: 'Sci-Fi',
    durationMinutes: 160,
    rating: 0,
    releaseDate: DateTime(2025, 3, 1),
    languages: kLanguages,
  ),
  Movie(
    id: 'm6',
    title: 'Baaghi 4',
    description: 'High-energy action and relentless combat sequences.',
    posterUrl: 'assets/posters/baaghi_4.jpg',
    genre: 'Action',
    durationMinutes: 140,
    rating: 0,
    releaseDate: DateTime(2025, 4, 10),
    languages: kLanguages,
  ),
  Movie(
    id: 'm7',
    title: 'The Conjuring: The Last Rites',
    description: 'A chilling finale to the famed paranormal case files.',
    posterUrl: 'assets/posters/the_conjuring_the_last_rites.jpg',
    genre: 'Horror',
    durationMinutes: 122,
    rating: 0,
    releaseDate: DateTime(2025, 5, 5),
    languages: kLanguages,
  ),
];

const List<String> kLanguages = <String>['English', 'Hindi', 'Tamil'];

const List<Theatre> kTheatres = <Theatre>[
  Theatre(id: 't1', name: 'PVR City Centre', location: 'Downtown'),
  Theatre(id: 't2', name: 'INOX Grand', location: 'Uptown'),
  Theatre(id: 't3', name: 'Cinepolis Arena', location: 'East Side'),
  Theatre(id: 't4', name: 'Miraj Galleria', location: 'West End'),
  Theatre(id: 't5', name: 'Carnival Plaza', location: 'Riverside'),
];

// Shows for the next two days for m1 and m2 in two theatres, languages vary
final List<ShowTime> kShowTimes = <ShowTime>[
  // Generate shows for next 3 days across all theatres and languages
  for (int d = 0; d < 3; d++)
    for (String theatreId in kTheatres.map((Theatre t) => t.id))
      for (String language in kLanguages) ...<ShowTime>[
        // War 2 (m1) - 3:00 PM, 6:00 PM, 9:00 PM
        ShowTime(
          id: 's-${d}-${theatreId}-${language}-m1-1500',
          movieId: 'm1',
          theatreId: theatreId,
          dateTime: DateTime.now().add(Duration(days: d)).copyWith(hour: 15, minute: 0),
          language: language,
        ),
        ShowTime(
          id: 's-${d}-${theatreId}-${language}-m1-1800',
          movieId: 'm1',
          theatreId: theatreId,
          dateTime: DateTime.now().add(Duration(days: d)).copyWith(hour: 18, minute: 0),
          language: language,
        ),
        ShowTime(
          id: 's-${d}-${theatreId}-${language}-m1-2100',
          movieId: 'm1',
          theatreId: theatreId,
          dateTime: DateTime.now().add(Duration(days: d)).copyWith(hour: 21, minute: 0),
          language: language,
        ),
        // F1 (m2) - 2:00 PM, 5:00 PM
        ShowTime(
          id: 's-${d}-${theatreId}-${language}-m2-1400',
          movieId: 'm2',
          theatreId: theatreId,
          dateTime: DateTime.now().add(Duration(days: d)).copyWith(hour: 14, minute: 0),
          language: language,
        ),
        ShowTime(
          id: 's-${d}-${theatreId}-${language}-m2-1700',
          movieId: 'm2',
          theatreId: theatreId,
          dateTime: DateTime.now().add(Duration(days: d)).copyWith(hour: 17, minute: 0),
          language: language,
        ),
        // Coolie (m3) - 12:00 PM, 4:00 PM
        ShowTime(
          id: 's-${d}-${theatreId}-${language}-m3-1200',
          movieId: 'm3',
          theatreId: theatreId,
          dateTime: DateTime.now().add(Duration(days: d)).copyWith(hour: 12, minute: 0),
          language: language,
        ),
        ShowTime(
          id: 's-${d}-${theatreId}-${language}-m3-1600',
          movieId: 'm3',
          theatreId: theatreId,
          dateTime: DateTime.now().add(Duration(days: d)).copyWith(hour: 16, minute: 0),
          language: language,
        ),
        // Vash (Level 2) (m4) - 11:00 AM, 8:00 PM
        ShowTime(
          id: 's-${d}-${theatreId}-${language}-m4-1100',
          movieId: 'm4',
          theatreId: theatreId,
          dateTime: DateTime.now().add(Duration(days: d)).copyWith(hour: 11, minute: 0),
          language: language,
        ),
        ShowTime(
          id: 's-${d}-${theatreId}-${language}-m4-2000',
          movieId: 'm4',
          theatreId: theatreId,
          dateTime: DateTime.now().add(Duration(days: d)).copyWith(hour: 20, minute: 0),
          language: language,
        ),
      ],
];


