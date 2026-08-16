import 'package:go_router/go_router.dart';

import '../screens/auth/login_screen.dart';
import '../screens/auth/register/register_step1_screen.dart';
import '../screens/auth/register/register_step2_screen.dart';
import '../screens/auth/register/register_step3_screen.dart';
import '../screens/home/homeScreen.dart';
import '../screens/chat/chat_screen.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',

  routes: [
    // =========================
    // AUTHENTIFICATION
    // =========================

    GoRoute(
      path: '/',
      builder: (context, state) => const LoginScreen(),
    ),

    GoRoute(
      path: '/register/step1',
      builder: (context, state) =>
      const RegisterStep1Screen(),
    ),

    GoRoute(
      path: '/register/step2',
      builder: (context, state) =>
      const RegisterStep2Screen(),
    ),

    GoRoute(
      path: '/register/step3',
      builder: (context, state) =>
      const RegisterStep3Screen(),
    ),

    // =========================
    // APPLICATION
    // =========================

    GoRoute(
      path: '/home',
      builder: (context, state) => const HomeScreen(),
    ),

    GoRoute(
      path: '/chat',
      builder: (context, state) => const ChatScreen(),
    ),
  ],
);