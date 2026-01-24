import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';
import '../features/auth/login_screen.dart';
import '../features/home/root_scaffold.dart';
import '../features/movies/movie_list_screen.dart';
import '../features/movies/movie_detail_screen.dart';
import '../features/cinemas/cinema_list_screen.dart';
import '../features/cinemas/cinema_details_screen.dart';
import '../features/community/community_feed_screen.dart';
import '../features/shop/shop_screen.dart';
import '../features/quiz/daily_quiz_screen.dart';
import '../features/profile/profile_screen.dart';
import '../features/tickets/booking_screen.dart';
import '../features/tickets/tickets_list_screen.dart';
import '../data/models/movie_model.dart';

final goRouterProvider = GoRouter(
  initialLocation: '/login',
  routes: [
    GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
    ShellRoute(
      builder: (context, state, child) => RootScaffold(child: child),
      routes: [
        GoRoute(path: '/movies', builder: (context, state) => const MovieListScreen(), routes: [
          GoRoute(
            path: 'details',
            builder: (context, state) {
               final movie = state.extra as Movie;
               return MovieDetailScreen(movie: movie);
            },
          ),
          GoRoute(
             path: 'book',
             builder: (context, state) => BookingScreen(movieTitle: state.extra as String),
          )
        ]),
        GoRoute(path: '/cinemas', builder: (context, state) => const CinemaListScreen(), routes: [
          GoRoute(
            path: 'details',
            builder: (context, state) {
              final cinemaId = state.extra as String;
              return CinemaDetailsScreen(cinemaId: cinemaId);
            },
          ),
        ]),
        GoRoute(path: '/community', builder: (context, state) => const CommunityFeedScreen()),
        GoRoute(path: '/shop', builder: (context, state) => const ShopScreen()),
        GoRoute(path: '/profile', builder: (context, state) => const ProfileScreen()),
        GoRoute(path: '/quiz', builder: (context, state) => const DailyQuizScreen()),
        GoRoute(path: '/tickets', builder: (context, state) => const TicketsListScreen()),
      ],
    ),
  ],
);