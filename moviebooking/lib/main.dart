import 'package:flutter/material.dart';
import 'screens/login_screen.dart';
import 'screens/signup_screen.dart';
import 'screens/movie_detail_screen.dart';
import 'screens/booking_screen.dart';
import 'models/movie.dart';
import 'package:provider/provider.dart';
import 'providers/booking_provider.dart';
import 'providers/user_provider.dart';
import 'screens/profile_screen.dart';
import 'data/dummy_data.dart' as dd;
import 'screens/theatre_selection_screen.dart';
import 'screens/seat_selection_screen.dart';
import 'screens/booking_confirmation_screen.dart';
import 'screens/tickets_screen.dart';
// Removed carousel_slider due to conflicts; using PageView banner instead
import 'widgets/movie_card.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: <ChangeNotifierProvider<dynamic>>[
        ChangeNotifierProvider<BookingProvider>(create: (_) => BookingProvider()),
        ChangeNotifierProvider<UserProvider>(create: (_) => UserProvider()),
      ],
      child: MaterialApp(
      title: 'Movie Booking',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.redAccent,
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF0F1115),
        cardTheme: const CardThemeData(
          elevation: 3,
          margin: EdgeInsets.zero,
          surfaceTintColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(16)),
            side: BorderSide(color: Colors.transparent, width: 0),
          ),
        ),
      ),
      debugShowCheckedModeBanner: false,
      initialRoute: '/login',
      routes: <String, WidgetBuilder>{
        '/login': (BuildContext context) => const LoginScreen(),
        '/signup': (BuildContext context) => const SignupScreen(),
        '/home': (BuildContext context) => const MyHomePage(title: 'Home'),
        '/tickets': (BuildContext context) => const TicketsScreen(),
        '/profile': (BuildContext context) => const ProfileScreen(),
      },
      onGenerateRoute: (RouteSettings settings) {
        if (settings.name == '/movie') {
          final Movie movie = settings.arguments! as Movie;
          return MaterialPageRoute<void>(
            builder: (_) => MovieDetailScreen(movie: movie),
          );
        }
        if (settings.name == '/booking') {
          final Movie movie = settings.arguments! as Movie;
          return MaterialPageRoute<void>(
            builder: (_) => BookingScreen(movie: movie),
          );
        }
        if (settings.name == '/theatres') {
          final Map<String, Object> args = settings.arguments! as Map<String, Object>;
          return MaterialPageRoute<void>(
            builder: (_) => TheatreSelectionScreen(
              movie: args['movie'] as Movie,
              language: args['language'] as String,
            ),
          );
        }
        if (settings.name == '/seats') {
          final Map<String, Object> args = settings.arguments! as Map<String, Object>;
          return MaterialPageRoute<void>(
            builder: (_) => SeatSelectionScreen(
              movie: args['movie'] as Movie,
              theatre: args['theatre'] as dynamic,
              showTime: args['showTime'] as dynamic,
            ),
          );
        }
        if (settings.name == '/confirm') {
          final Map<String, Object> args = settings.arguments! as Map<String, Object>;
          return MaterialPageRoute<void>(
            builder: (_) => BookingConfirmationScreen(
              movie: args['movie'] as Movie,
              theatre: args['theatre'] as dynamic,
              showTime: args['showTime'] as dynamic,
              seats: (args['seats'] as List<dynamic>).cast<String>(),
            ),
          );
        }
        return null;
      },
      ),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.person_outline),
            onPressed: () => Navigator.pushNamed(context, '/profile'),
          ),
        ],
      ),
      body: DefaultTabController(
        length: 3,
        child: Column(
          children: <Widget>[
            // Banner carousel removed as requested
            const TabBar(tabs: <Tab>[Tab(text: 'Recent'), Tab(text: 'Upcoming'), Tab(text: 'Tickets')]),
            Expanded(
              child: TabBarView(
                children: <Widget>[
                  _MovieGrid(movies: dd.kRecentMovies),
                  _MovieGrid(movies: dd.kUpcomingMovies),
                  const TicketsScreen(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MovieGrid extends StatelessWidget {
  const _MovieGrid({required this.movies});

  final List<Movie> movies;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(12),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 0.72,
      ),
      itemCount: movies.length,
      itemBuilder: (BuildContext context, int index) {
        final Movie movie = movies[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: 4),
          child: MovieCard(
            movie: movie,
            onTap: () => Navigator.pushNamed(context, '/movie', arguments: movie),
          ),
        );
      },
    );
  }
}

// Banner carousel widget removed
