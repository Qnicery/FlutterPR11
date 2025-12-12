import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import '/ui/screens/add_review_screen.dart';
import '/ui/screens/booking_screen.dart';
import '/ui/screens/faq_screen.dart';
import '/ui/screens/favorite_screen.dart';
import '/ui/screens/history_screen.dart';
import '/ui/screens/hotel_detail_screen.dart';
import '/ui/screens/hotels_screen.dart';
import '/ui/screens/login_screen.dart';
import '/ui/screens/profile_screen.dart';
import '/ui/screens/register_screen.dart';
import '/ui/screens/settings_screen.dart';
import '/ui/deligates/add_review_store.dart';
import 'data/auth_store.dart';
import '/ui/deligates/booking_form_store.dart';
import 'data/booking_store.dart';
import '/ui/deligates/faq_store.dart';
import '/ui/deligates/favorites_store.dart';
import 'data/hotels_store.dart';
import 'data/review_store.dart';
import 'domain/models/hotel.dart';




final getIt = GetIt.instance;

void main() {
  getIt.registerLazySingleton(() => AuthStore());
  getIt.registerLazySingleton(() => BookingStore());
  getIt.registerLazySingleton(() => HotelsStore());
  getIt.registerLazySingleton(() => BookingFormStore());
  getIt.registerLazySingleton(() => ReviewStore());
  getIt.registerLazySingleton(() => AddReviewStore());
  getIt.registerLazySingleton(() => FavoritesStore());
  getIt.registerLazySingleton(() => FaqStore());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = getIt<AuthStore>();
    final GoRouter _router = GoRouter(
      initialLocation: '/hotels',
      redirect: (context, state) {
        final loggedIn = auth.isLoggedIn;
        final goingToLogin = state.matchedLocation == '/login';
        final goingToRegister = state.matchedLocation == '/register';

        if (!loggedIn && !goingToLogin && !goingToRegister) {
          return '/login';
        }

        return null;
      },
      routes: [
        GoRoute(
          name: 'login',
          path: '/login',
          builder: (_, __) => const LoginScreen(),
        ),
        GoRoute(
          name: 'register',
          path: '/register',
          builder: (_, __) => const RegisterScreen(),
        ),
        GoRoute(
          name: 'hotels',
          path: '/hotels',
          builder: (context, state) => const HotelsScreen(),
          routes: [
            GoRoute(
              name: 'hotelDetail',
              path: 'detail',
              builder: (context, state) {
                final hotel = state.extra as Hotel;
                return HotelDetailScreen(hotel: hotel);
              },
              routes: [
                GoRoute(
                  name: 'booking',
                  path: 'booking',
                  builder: (context, state) {
                    final hotel = state.extra as Hotel;
                    return BookingScreen(hotel: hotel);
                  },
                ),
                GoRoute(
                  name: 'review',
                  path: 'review',
                  builder: (context, state) {
                    final hotel = state.extra as Hotel;
                    return AddReviewScreen(hotel: hotel);
                  },
                ),
              ],
            ),
          ],
        ),
        GoRoute(
          name: 'history',
          path: '/history',
          builder: (context, state)=> const HistoryScreen(),
        ),
        GoRoute(
          name: 'profile',
          path: '/profile',
          builder: (context, state) => const ProfileScreen(),
          routes: [
            GoRoute(
              name: 'settings',
              path: 'settings',
              builder: (context, state) => const SettingsScreen(),
              routes: [
                GoRoute(
                  name: 'faq',
                  path: 'faq',
                  builder: (context, state) => const FaqScreen(),
                )
              ]
            ),
          ],
        ),
        GoRoute(
          name: 'favorites',
          path: '/favorites',
          builder: (context, state) => const FavoritesScreen(),
        ),
      ],
    );
    return MaterialApp.router(
        title: 'Бронирование отелей',
        theme: ThemeData(primarySwatch: Colors.blue),
        routerConfig: _router,
      );
  }
}

