import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../features/home/presentation/pages/home_page.dart';
import '../features/search/presentation/pages/search_page.dart';
import '../features/map/presentation/pages/map_page.dart';
import '../features/favorites/presentation/pages/favorites_page.dart';
import '../features/appointment/presentation/pages/appointments_page.dart';
import '../features/settings/presentation/pages/settings_page.dart';
import '../features/top/presentation/pages/top_page.dart';
import '../features/institution/presentation/pages/institution_detail_page.dart';
import '../features/doctor/presentation/pages/doctor_detail_page.dart';
import '../features/onboarding/presentation/pages/onboarding_page.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    // Onboarding
    GoRoute(
      path: '/onboarding',
      builder: (context, state) => const OnboardingPage(),
    ),
    
    // Main app with bottom navigation
    ShellRoute(
      builder: (context, state, child) => MainScaffold(child: child),
      routes: [
        // Home
        GoRoute(
          path: '/',
          builder: (context, state) => const HomePage(),
        ),
        
        // Search
        GoRoute(
          path: '/search',
          builder: (context, state) => const SearchPage(),
        ),
        
        // Map
        GoRoute(
          path: '/map',
          builder: (context, state) => const MapPage(),
        ),
        
        // Favorites
        GoRoute(
          path: '/favorites',
          builder: (context, state) => const FavoritesPage(),
        ),
        
        // Appointments
        GoRoute(
          path: '/appointments',
          builder: (context, state) => const AppointmentsPage(),
        ),
        
        // Settings
        GoRoute(
          path: '/settings',
          builder: (context, state) => const SettingsPage(),
        ),
        
        // Top
        GoRoute(
          path: '/top',
          builder: (context, state) => const TopPage(),
        ),
      ],
    ),
    
    // Detail pages (not in bottom navigation)
    GoRoute(
      path: '/institution/:id',
      builder: (context, state) {
        final id = state.pathParameters['id']!;
        return InstitutionDetailPage(institutionId: id);
      },
    ),
    
    GoRoute(
      path: '/doctor/:id',
      builder: (context, state) {
        final id = state.pathParameters['id']!;
        return DoctorDetailPage(doctorId: id);
      },
    ),
  ],
);

class MainScaffold extends StatefulWidget {
  final Widget child;

  const MainScaffold({
    super.key,
    required this.child,
  });

  @override
  State<MainScaffold> createState() => _MainScaffoldState();
}

class _MainScaffoldState extends State<MainScaffold> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: widget.child,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) {
          setState(() {
            _currentIndex = index;
          });
          
          switch (index) {
            case 0:
              context.go('/');
              break;
            case 1:
              context.go('/search');
              break;
            case 2:
              context.go('/map');
              break;
            case 3:
              context.go('/favorites');
              break;
            case 4:
              context.go('/appointments');
              break;
          }
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.search_outlined),
            selectedIcon: Icon(Icons.search),
            label: 'Search',
          ),
          NavigationDestination(
            icon: Icon(Icons.map_outlined),
            selectedIcon: Icon(Icons.map),
            label: 'Map',
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite_outline),
            selectedIcon: Icon(Icons.favorite),
            label: 'Favorites',
          ),
          NavigationDestination(
            icon: Icon(Icons.calendar_today_outlined),
            selectedIcon: Icon(Icons.calendar_today),
            label: 'Appointments',
          ),
        ],
      ),
    );
  }
}
