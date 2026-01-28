import 'package:brahmakoshpartners/features/auth/pages/login_screen.dart';
import 'package:brahmakoshpartners/features/auth/pages/registartion_screen.dart';
import 'package:brahmakoshpartners/features/auth/pages/splash_screen.dart.dart';
import 'package:brahmakoshpartners/features/bottom_nav_bar.dart/bottom_nav.dart';
import 'package:go_router/go_router.dart';

enum Routes { splashScreen, app, loginScreen, register }

final GoRouter goRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      name: Routes.splashScreen.name,
      builder: (context, state) => SplashScreen(),
    ),
    GoRoute(
      path: '/login',
      name: Routes.loginScreen.name,
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
  path: '/register',
  name: Routes.register.name,
  builder: (context, state) =>  RegistrationScreen(),
),

    GoRoute(
      path: '/app',
      name: Routes.app.name,
      builder: (context, state) => const MainShell(),
    ),
  ],
);
