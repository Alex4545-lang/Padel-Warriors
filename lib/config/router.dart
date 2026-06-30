import 'package:go_router/go_router.dart';
import '../screens/auth/login_screen.dart';
import '../screens/auth/signup_screen.dart';
import '../screens/dashboard/dashboard_screen.dart';
import '../screens/players/player_list_screen.dart';
import '../screens/players/player_detail_screen.dart';
import '../screens/players/add_player_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/login',
  routes: [
    // Auth Routes
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/signup',
      builder: (context, state) => const SignUpScreen(),
    ),
    
    // Dashboard Route
    GoRoute(
      path: '/dashboard',
      builder: (context, state) => const DashboardScreen(),
    ),
    
    // Player Routes
    GoRoute(
      path: '/players',
      builder: (context, state) => const PlayerListScreen(),
    ),
    GoRoute(
      path: '/players/:id',
      builder: (context, state) => PlayerDetailScreen(
        playerId: state.pathParameters['id']!,
      ),
    ),
    GoRoute(
      path: '/players/add',
      builder: (context, state) => const AddPlayerScreen(),
    ),
  ],
);
