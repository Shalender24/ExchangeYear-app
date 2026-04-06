import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../features/auth/providers/auth_provider.dart';
import '../../features/splash/screens/splash_screen.dart';
import '../../features/auth/screens/login_screen.dart';
import '../../features/auth/screens/register_screen.dart';
import '../../features/auth/screens/forget_password_screen.dart';
import '../../features/auth/screens/role_selection_screen.dart';
import '../../features/auth/screens/verification_upload_screen.dart';

part 'app_router.g.dart';

class AuthListenable extends ChangeNotifier {
  AuthListenable(this.ref) {
    ref.listen(
      authProvider,
      (previous, next) {
        notifyListeners();
      },
    );
  }
  final Ref ref;
}

@riverpod
GoRouter appRouter(AppRouterRef ref) {
  final authListenable = AuthListenable(ref);

  return GoRouter(
    initialLocation: '/',
    refreshListenable: authListenable,
    debugLogDiagnostics: true,
    redirect: (context, state) {
      final authState = ref.read(authProvider);
      final isAuthLoading = authState.isLoading;
      final user = authState.valueOrNull;

      final path = state.matchedLocation;
      final isSplash = path == '/';
      final isAuthRoute = path == '/login' ||
          path == '/register' ||
          path == '/forget-password' ||
          path == '/role-selection' ||
          path == '/verify';

      // Still loading, let it be (could be on splash screen)
      if (isAuthLoading) return null;

      // Unauthenticated user
      if (user == null) {
        // If navigating to main app, push them to login. Splash can stay briefly.
        if (!isAuthRoute && !isSplash) {
          return '/login';
        }
        return null; // let them continue to auth routes
      }

      // Authenticated user
      if (isAuthRoute || isSplash) {
        return '/feed';
      }

      return null;
    },
    routes: [
      GoRoute(
        path: '/',
        name: 'splash',
        builder: (context, state) => const SplashScreen(),
      ),
      // Auth Routes
      GoRoute(
        path: '/login',
        name: 'login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/register',
        name: 'register',
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: '/forget-password',
        name: 'forget-password',
        builder: (context, state) => const ForgetPasswordScreen(),
      ),
      GoRoute(
        path: '/role-selection',
        name: 'role-selection',
        builder: (context, state) {
          final registerData = state.extra as Map<String, dynamic>? ?? {};
          return RoleSelectionScreen(registerData: registerData);
        },
      ),
      GoRoute(
        path: '/verify',
        name: 'verify',
        builder: (context, state) {
          final registerData = state.extra as Map<String, dynamic>? ?? {};
          return VerificationUploadScreen(registerData: registerData);
        },
      ),

      // Main App (Shell Route for Bottom Nav)
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return Scaffold(
            body: navigationShell,
            bottomNavigationBar: BottomNavigationBar(
              currentIndex: navigationShell.currentIndex,
              type: BottomNavigationBarType.fixed,
              selectedItemColor: Theme.of(context).colorScheme.primary,
              unselectedItemColor: Colors.grey,
              onTap: (index) => navigationShell.goBranch(index),
              items: const [
                BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Feed'),
                BottomNavigationBarItem(icon: Icon(Icons.explore), label: 'Guide'),
                BottomNavigationBarItem(icon: Icon(Icons.camera_alt), label: 'Booth'),
                BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
              ],
            ),
          );
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/feed',
                name: 'feed',
                builder: (context, state) => const Scaffold(body: Center(child: Text('Community Feed'))),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/explore',
                name: 'explore',
                builder: (context, state) => const Scaffold(body: Center(child: Text('Agency Guide'))),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/booth',
                name: 'booth',
                builder: (context, state) => const Scaffold(body: Center(child: Text('Photo Booth'))),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/profile',
                name: 'profile',
                builder: (context, state) {
                  return Scaffold(
                    appBar: AppBar(title: const Text('Profile')),
                    body: Center(
                      child: Consumer(
                        builder: (context, ref, _) {
                          return ElevatedButton(
                            onPressed: () {
                               ref.read(authProvider.notifier).logout();
                            },
                            child: const Text('Log Out'),
                          );
                        }
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    ],
  );
}
