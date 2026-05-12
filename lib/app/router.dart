



import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../features/auth/presentation/login_screen.dart';
import '../features/auth/presentation/register_screen.dart';
import '../features/watchpoint/presentation/map_screen.dart';
import '../features/ndvi/presentation/ndvi_screen.dart';
import '../features/feed/presentation/feed_screen.dart';
import '../features/feed/presentation/create_post_screen.dart';
import '../services/supabase_service.dart';

part 'router.g.dart';


class AppRoutes {
  AppRoutes._();

  static const login = '/login';
  static const register = '/register';
  static const map = '/map';
  static const ndvi = '/ndvi/:watchpointId';
  static const feed = '/feed';
  static const feedCreate = '/feed/create';

  static String ndviPath(String watchpointId) => '/ndvi/$watchpointId';
}


@riverpod
GoRouter router(Ref ref) {
  return GoRouter(
    initialLocation: AppRoutes.map,
    debugLogDiagnostics: true,
    redirect: _authGuard,
    routes: [

      GoRoute(
        path: AppRoutes.login,
        name: 'login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: AppRoutes.register,
        name: 'register',
        builder: (context, state) => const RegisterScreen(),
      ),


      GoRoute(
        path: AppRoutes.map,
        name: 'map',
        builder: (context, state) => const MapScreen(),
      ),


      GoRoute(
        path: AppRoutes.ndvi,
        name: 'ndvi',
        builder: (context, state) {
          final watchpointId = state.pathParameters['watchpointId'] ?? '';
          return NdviScreen(watchpointId: watchpointId);
        },
      ),


      GoRoute(
        path: AppRoutes.feed,
        name: 'feed',
        builder: (context, state) => const FeedScreen(),
        routes: [
          GoRoute(
            path: 'create',
            name: 'feedCreate',
            builder: (context, state) => const CreatePostScreen(),
          ),
        ],
      ),
    ],


    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 64, color: Colors.red),
            const SizedBox(height: 16),
            Text(
              'Halaman tidak ditemukan',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(state.error?.message ?? ''),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => context.go(AppRoutes.map),
              child: const Text('Kembali ke Peta'),
            ),
          ],
        ),
      ),
    ),
  );
}


Future<String?> _authGuard(BuildContext context, GoRouterState state) async {
  final isAuthenticated = SupabaseService.instance.isAuthenticated;
  final isAuthRoute = state.matchedLocation == AppRoutes.login ||
      state.matchedLocation == AppRoutes.register;

  if (!isAuthenticated && !isAuthRoute) {

    return AppRoutes.login;
  }

  if (isAuthenticated && isAuthRoute) {

    return AppRoutes.map;
  }

  return null; // Tidak ada redirect
}
